package service

import (
        "context"
        "fmt"
        "net/http"
        "strings"
        "sync"
        "time"

        "github.com/armanlife/arman-vpn-client/core/internal/config"
        "github.com/armanlife/arman-vpn-client/core/internal/logx"
        "github.com/armanlife/arman-vpn-client/core/internal/pubengine"
)

// The public engine's API: the app's عمومی page reads the servers and the
// engine's state here, brings servers (subscriptions and pasted links),
// picks one, pings them, and switches the engine on and off. Every change
// saves the configuration, and one that the running engine carries is
// applied by an ordinary engine restart.

// pubServerView is one server as GET /api/public reports it: everything
// but its secrets, which never leave the core.
type pubServerView struct {
        ID      string `json:"id"`
        Name    string `json:"name"`
        Proto   string `json:"proto"`
        Host    string `json:"host"`
        Port    int    `json:"port"`
        Source  string `json:"source,omitempty"`
        TLS     string `json:"tls,omitempty"`
        Network string `json:"network,omitempty"`
        MS      int64  `json:"ms,omitempty"`
        Down    bool   `json:"down,omitempty"` // the last ping could not reach it
}

// pubState is GET /api/public's answer: which engine runs, what the public
// half holds, and whether the running engine really passes traffic.
type pubState struct {
        Engine        string                   `json:"engine"`
        Selected      string                   `json:"selected"`
        Servers       []pubServerView          `json:"servers"`
        Subscriptions []pubengine.Subscription `json:"subscriptions"`
        ProbeOK       bool                     `json:"probe_ok"`
        ProbeAt       string                   `json:"probe_at,omitempty"`
        ProbeError    string                   `json:"probe_error,omitempty"`
}

// publicState gathers the current view.
func (d *Daemon) publicState() pubState {
        cfg := d.config()
        state := pubState{
                Engine:   config.EngineName(cfg.Proxy.Engine),
                Selected: cfg.Public.Selected,
        }
        state.Subscriptions = append(state.Subscriptions, cfg.Public.States...)
        latencies := d.publicLatencies()
        down := lastPublicDown()
        for _, s := range cfg.Public.Servers {
                view := pubServerView{
                        ID: s.ID, Name: pubServerName(s), Proto: s.Proto,
                        Host: s.Host, Port: s.Port, Source: s.Source,
                        TLS: s.TLS, Network: s.Network,
                }
                if ms, ok := latencies[s.ID]; ok {
                        view.MS = ms
                }
                view.Down = down[s.ID]
                state.Servers = append(state.Servers, view)
        }
        if ok, at, errText, known := lastPublicProbe(); known {
                state.ProbeOK = ok
                state.ProbeAt = at.Format(time.RFC3339)
                state.ProbeError = errText
        }
        return state
}

// The probe memo: whether the running public engine's last probe went
// through, for the state page.
var (
        probeMemoMu  sync.Mutex
        probeMemoOK  bool
        probeMemoAt  time.Time
        probeMemoErr string
        probeMemoSet bool
)

// rememberPublicProbe stores the last probe's outcome.
func rememberPublicProbe(err error) {
        probeMemoMu.Lock()
        defer probeMemoMu.Unlock()
        probeMemoSet, probeMemoAt = true, time.Now()
        if err != nil {
                probeMemoOK, probeMemoErr = false, err.Error()
        } else {
                probeMemoOK, probeMemoErr = true, ""
        }
        publicProbeOK.Store(probeMemoOK)
}

// lastPublicProbe reports the memo; unknown when no probe ran yet.
func lastPublicProbe() (ok bool, at time.Time, errText string, known bool) {
        probeMemoMu.Lock()
        defer probeMemoMu.Unlock()
        return probeMemoOK, probeMemoAt, probeMemoErr, probeMemoSet
}

// resetPublicProbe clears the memo: a fresh engine start says nothing about
// its traffic yet, so the last run's failed probe must not stand as this
// one's answer — the app would show a stale red error over a healthy
// engine until a new probe ran.
func resetPublicProbe() {
        probeMemoMu.Lock()
        defer probeMemoMu.Unlock()
        probeMemoSet, probeMemoOK, probeMemoErr = false, false, ""
        publicProbeOK.Store(false)
}

// The last ping sweep's failures, by server ID, guarded like the memo.
var (
        downMu    sync.Mutex
        downKnown = make(map[string]bool)
)

// rememberPublicDown stores the sweep's failures.
func rememberPublicDown(results map[string]pubengine.PingResult) {
        downMu.Lock()
        defer downMu.Unlock()
        for id, res := range results {
                downKnown[id] = res.Error != ""
        }
}

// lastPublicDown is the last sweep's failures.
func lastPublicDown() map[string]bool {
        downMu.Lock()
        defer downMu.Unlock()
        out := make(map[string]bool, len(downKnown))
        for id, down := range downKnown {
                out[id] = down
        }
        return out
}

// savePublic applies a change to the config's public half and saves it.
// restart says whether the running engine must pick the change up.
func (d *Daemon) savePublic(mutate func(*config.Config), restart bool) error {
        cfg := d.config()
        mutate(&cfg)
        if err := cfg.Validate(); err != nil {
                return err
        }
        if err := config.Save(d.paths.Config, cfg); err != nil {
                return err
        }
        d.mu.Lock()
        d.cfg = cfg
        d.mu.Unlock()
        if restart {
                d.RequestRestart()
        }
        return nil
}

// handlePublic answers GET /api/public with the state above.
func (s *dashboardServer) handlePublic(w http.ResponseWriter, r *http.Request) {
        writeJSON(w, http.StatusOK, s.d.publicState())
}

// handlePublicSubscriptions answers PUT /api/public/subscriptions: it
// replaces the subscription URLs, fetches each at once, and replaces the
// servers the subscriptions own. A failing subscription is reported, not
// fatal.
func (s *dashboardServer) handlePublicSubscriptions(w http.ResponseWriter, r *http.Request) {
        var in struct {
                URLs []string `json:"urls"`
        }
        if !readJSON(w, r, &in) {
                return
        }
        urls := make([]string, 0, len(in.URLs))
        for _, u := range in.URLs {
                if u = strings.TrimSpace(u); u != "" {
                        urls = append(urls, u)
                }
        }
        for _, u := range urls {
                if !strings.HasPrefix(u, "http://") && !strings.HasPrefix(u, "https://") {
                        writeError(w, http.StatusBadRequest, fmt.Sprintf("%q is not an http or https URL", u))
                        return
                }
        }
        servers, states := pubengine.FetchAll(nil, urls)
        // The merge (the subscriptions own the servers they produced,
        // hand-pasted ones survive, the selection survives its server) is
        // the one pubApplyFetch shares with the start's own refresh.
        restart := false
        err := s.d.savePublic(func(c *config.Config) {
                restart = pubApplyFetch(c, urls, servers, states)
        }, false)
        if err != nil {
                writeError(w, http.StatusBadRequest, err.Error())
                return
        }
        if restart {
                s.d.RequestRestart()
        }
        state := s.d.publicState()
        logx.Info("subscriptions refreshed urls=%d servers=%d", len(urls), len(state.Servers))
        writeJSON(w, http.StatusOK, state)
}

// pubHasServer says the server list holds the given ID.
func pubHasServer(servers []pubengine.Server, id string) bool {
        for _, s := range servers {
                if s.ID == id {
                        return true
                }
        }
        return false
}

// handlePublicImport answers POST /api/public/import: it parses pasted
// links (one per line, any of the four schemes) and adds the new ones.
func (s *dashboardServer) handlePublicImport(w http.ResponseWriter, r *http.Request) {
        var in struct {
                Links string `json:"links"`
        }
        if !readJSON(w, r, &in) {
                return
        }
        if strings.TrimSpace(in.Links) == "" {
                writeError(w, http.StatusBadRequest, "paste one or more links")
                return
        }
        parsed, skipped := pubengine.ParseList(in.Links, "manual")
        if len(parsed) == 0 {
                writeError(w, http.StatusBadRequest, "no readable link in the text")
                return
        }
        cfg := s.d.config()
        merged := pubDedup(append(append([]pubengine.Server(nil), cfg.Public.Servers...), parsed...))
        added := len(merged) - len(cfg.Public.Servers)
        err := s.d.savePublic(func(c *config.Config) {
                c.Public.Servers = merged
        }, false)
        if err != nil {
                writeError(w, http.StatusBadRequest, err.Error())
                return
        }
        logx.Info("links imported added=%d skipped=%d total=%d", added, skipped, len(merged))
        writeJSON(w, http.StatusOK, struct {
                Added   int      `json:"added"`
                Skipped int      `json:"skipped"`
                State   pubState `json:"state"`
        }{added, skipped, s.d.publicState()})
}

// handlePublicServerDelete answers DELETE /api/public/server/{id}.
func (s *dashboardServer) handlePublicServerDelete(w http.ResponseWriter, r *http.Request) {
        id := r.PathValue("id")
        cfg := s.d.config()
        if !pubHasServer(cfg.Public.Servers, id) {
                writeError(w, http.StatusNotFound, "no such server")
                return
        }
        restart := pubEngineOn(cfg) && cfg.Public.Selected == id
        err := s.d.savePublic(func(c *config.Config) {
                kept := c.Public.Servers[:0:0]
                for _, s := range c.Public.Servers {
                        if s.ID != id {
                                kept = append(kept, s)
                        }
                }
                c.Public.Servers = kept
                if c.Public.Selected == id {
                        c.Public.Selected = ""
                }
        }, restart)
        if err != nil {
                writeError(w, http.StatusBadRequest, err.Error())
                return
        }
        writeJSON(w, http.StatusOK, s.d.publicState())
}

// handlePublicSelect answers POST /api/public/select: the server the
// engine connects through, applied at once when the engine runs.
func (s *dashboardServer) handlePublicSelect(w http.ResponseWriter, r *http.Request) {
        var in struct {
                ID string `json:"id"`
        }
        if !readJSON(w, r, &in) {
                return
        }
        cfg := s.d.config()
        if in.ID != "" && !pubHasServer(cfg.Public.Servers, in.ID) {
                writeError(w, http.StatusNotFound, "no such server")
                return
        }
        restart := pubEngineOn(cfg)
        err := s.d.savePublic(func(c *config.Config) {
                c.Public.Selected = in.ID
        }, restart)
        if err != nil {
                writeError(w, http.StatusBadRequest, err.Error())
                return
        }
        writeJSON(w, http.StatusOK, s.d.publicState())
}

// handlePublicPing answers POST /api/public/ping: every server's TCP
// handshake latency, measured at once.
func (s *dashboardServer) handlePublicPing(w http.ResponseWriter, r *http.Request) {
        servers := s.d.config().Public.Servers
        if len(servers) == 0 {
                writeError(w, http.StatusConflict, "no server to ping")
                return
        }
        results := pubengine.PingAll(servers, 5*time.Second)
        rememberPublicLatencies(results)
        rememberPublicDown(results)
        writeJSON(w, http.StatusOK, struct {
                Latencies map[string]pubengine.PingResult `json:"latencies"`
        }{results})
}

// handlePublicEngine answers POST /api/public/engine: the switch between
// the Firefox engine and the public one, saved and applied at once.
func (s *dashboardServer) handlePublicEngine(w http.ResponseWriter, r *http.Request) {
        var in struct {
                Engine string `json:"engine"`
        }
        if !readJSON(w, r, &in) {
                return
        }
        if in.Engine != config.EngineFirefox && in.Engine != config.EnginePublic {
                writeError(w, http.StatusBadRequest, fmt.Sprintf("the engine must be \"firefox\" or \"public\", not %q", in.Engine))
                return
        }
        err := s.d.savePublic(func(c *config.Config) {
                c.Proxy.Engine = in.Engine
        }, true)
        if err != nil {
                writeError(w, http.StatusBadRequest, err.Error())
                return
        }
        logx.Info("the engine switched to %s", in.Engine)
        writeJSON(w, http.StatusOK, s.d.publicState())
}

// handlePublicProbe answers POST /api/public/probe: one real request
// through the running engine — the connected check the app's عمومی page
// shows. The app's ordinary connection test goes through the same chain,
// so this is its fast, focused form.
func (s *dashboardServer) handlePublicProbe(w http.ResponseWriter, r *http.Request) {
        ctx, cancel := context.WithTimeout(r.Context(), 20*time.Second)
        defer cancel()
        err := s.d.pubProbe(ctx)
        rememberPublicProbe(err)
        if err != nil {
                writeJSON(w, http.StatusOK, struct {
                        OK    bool   `json:"ok"`
                        Error string `json:"error"`
                }{false, err.Error()})
                return
        }
        writeJSON(w, http.StatusOK, struct {
                OK bool `json:"ok"`
        }{true})
}
