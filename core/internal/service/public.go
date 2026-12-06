package service

import (
	"context"
	"errors"
	"net"
	"sort"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"github.com/armanlife/arman-vpn-client/core/internal/config"
	"github.com/armanlife/arman-vpn-client/core/internal/logx"
	"github.com/armanlife/arman-vpn-client/core/internal/proxy"
	"github.com/armanlife/arman-vpn-client/core/internal/pubengine"
	"github.com/armanlife/arman-vpn-client/core/internal/tun"
)

// The public engine (proxy.engine "public"): the proxy's clients reach the
// user's own servers instead of Mozilla's relay. Everything the clients
// see stays the same — the SOCKS5 listener, its login, the routing rules,
// the connections page — and only what RoutedOpener hands the tunnels to
// changes: sing-box, in process, carrying one of the user's servers.

// pubUpstream opens the tunnels of the public engine: every one goes
// through the running sing-box instance's mixed inbound, and sing-box
// speaks the server's protocol. It implements the same interfaces the
// WARP engine's upstream does.
type pubUpstream struct {
	rt *pubengine.Runtime
}

// OpenTunnel opens a TCP tunnel to authority ("host:port") through the
// engine's server.
func (u *pubUpstream) OpenTunnel(authority string) (net.Conn, error) {
	return u.rt.DialTCP(authority)
}

// OpenTunnelForClient is OpenTunnel: the public engine keeps no per-client
// session to pin a client's tunnels to.
func (u *pubUpstream) OpenTunnelForClient(authority, clientKey string) (net.Conn, error) {
	return u.rt.DialTCP(authority)
}

// OpenUDP opens a UDP association to authority through the engine's
// server, as the proxy.UDPTunnel the SOCKS entry serves to clients.
func (u *pubUpstream) OpenUDP(authority, clientKey string) (proxy.UDPTunnel, error) {
	ctx, cancel := context.WithTimeout(context.Background(), connectTimeout)
	defer cancel()
	assoc, err := u.rt.DialUDP(ctx)
	if err != nil {
		return nil, err
	}
	return &pubUDPTunnel{assoc: assoc, target: authority}, nil
}

// pubUDPTunnel carries one destination's packets through the engine's
// SOCKS UDP association: every packet names the one target, every reply is
// read back.
type pubUDPTunnel struct {
	assoc  *tun.UDPAssociation
	target string
	once   sync.Once
}

func (t *pubUDPTunnel) ReadPacket(p []byte) (int, error) {
	n, _, err := t.assoc.Recv(p)
	return n, err
}

func (t *pubUDPTunnel) WritePacket(p []byte) error {
	return t.assoc.Send(t.target, p)
}

func (t *pubUDPTunnel) Close() error {
	t.once.Do(t.assoc.Close)
	return nil
}

// pickPublicServer chooses the server the engine connects through: the
// selected one when it still exists, else the fastest the last ping knew,
// else the first.
func (d *Daemon) pickPublicServer(cfg config.Config) (pubengine.Server, error) {
	if len(cfg.Public.Servers) == 0 {
		return pubengine.Server{}, pubengine.ErrNoServers
	}
	if id := cfg.Public.Selected; id != "" {
		for _, s := range cfg.Public.Servers {
			if s.ID == id {
				return s, nil
			}
		}
		logx.Warn("the selected public server %s is gone; the fastest takes over", id)
	}
	// The last ping's latencies pick the fastest, where they are known.
	latencies := d.publicLatencies()
	best, bestMS := -1, int64(-1)
	for i, s := range cfg.Public.Servers {
		ms, known := latencies[s.ID]
		if known && (best < 0 || ms < bestMS) {
			best, bestMS = i, ms
		}
	}
	if best >= 0 {
		return cfg.Public.Servers[best], nil
	}
	return cfg.Public.Servers[0], nil
}

// startPublicEngine is startEngine for proxy.engine "public": the same
// SOCKS entries, with sing-box and one user server behind them. No account
// takes part: the servers are the user's own.
func (d *Daemon) startPublicEngine(cfg config.Config, ln net.Listener) (*proxyEngine, error) {
	server, err := d.pickPublicServer(cfg)
	if err != nil {
		_ = ln.Close()
		return nil, err
	}
	rt, err := pubengine.Start(server)
	if err != nil {
		_ = ln.Close()
		return nil, err
	}
	// The engine is new; the last run's probe says nothing about it. The
	// stale answer would stand over the fresh engine as a red word until
	// the next probe ran, so it goes now.
	resetPublicProbe()
	engine := &proxyEngine{
		cfg:        cfg,
		statusFile: d.paths.Status,
		listener:   ln,
		startedAt:  time.Now(),
		pub:        rt,
	}
	routed := proxy.NewRoutedOpener(&pubUpstream{rt: rt})
	routed.SetRouter(d.currentRouter())
	engine.routed = routed
	socks := proxy.NewSOCKSServer(routed, config.HandshakeTimeout, config.IdleTimeout, cfg.Proxy.MaxConnections)
	socks.Auth = proxy.SOCKSCredentials(cfg.Proxy.Username, cfg.Proxy.Password)
	socks.Notices = d.notices
	socks.Conns, socks.Transport = d.conns, engine.currentTransport
	if socks.Auth == nil && !hostIsLoopbackListen(cfg.Proxy.Listen) {
		logx.Warn("the SOCKS5 proxy is reachable from other devices without a password; set proxy.username and proxy.password listen=%s", cfg.Proxy.Listen)
	}
	go proxy.ServeSOCKS(ln, socks)
	tunUser, tunPassword := d.tunCredentials()
	tunSOCKS := proxy.NewSOCKSServer(routed, config.HandshakeTimeout, config.IdleTimeout, tunMaxConnections)
	tunSOCKS.Auth = proxy.SOCKSCredentials(tunUser, tunPassword)
	tunSOCKS.Notices = d.notices
	tunSOCKS.Conns, tunSOCKS.Inbound, tunSOCKS.Transport = d.conns, "tun", engine.currentTransport
	tunSOCKS.Allow, tunSOCKS.AllowUDP = d.TunnelAllows, d.TunnelAllowsUDP
	engine.tunSOCKS = tunSOCKS
	logx.Info("SOCKS5 proxy started listen=%s engine=public server=%s (%s) via %s",
		ln.Addr().String(), server.Name, server.Proto, rt.Addr())
	return engine, nil
}

// pubIdleSleeping is false for a public engine: sing-box stays up while the
// engine runs, and the WARP engine's idle sleep has nothing to wake here.
func (e *proxyEngine) pubIdleSleeping() bool {
	return e.pub != nil
}

// stopPubRuntime ends the running sing-box instance, if there is one.
func (e *proxyEngine) stopPubRuntime() {
	if e.pub != nil {
		e.pub.Stop()
		e.pub = nil
	}
}

// pubProbe runs the public engine's probe through the whole chain — the
// SOCKS entry, the routing, sing-box, and the server — and answers whether
// traffic really reaches the internet through the server.
func (d *Daemon) pubProbe(ctx context.Context) error {
	engine := d.currentEngine()
	if engine == nil || engine.pub == nil {
		return errors.New("the public engine is not running")
	}
	return engine.pub.Probe(ctx)
}

// pubEngineOn says the engine field selects the public engine.
func pubEngineOn(cfg config.Config) bool {
	return config.EngineName(cfg.Proxy.Engine) == config.EnginePublic
}

// pubSources replaces the servers of the given sources with fresh ones and
// keeps everything else: a subscription refresh does not disturb the
// servers pasted by hand, and re-fetched servers keep their IDs when their
// link did not change.
func pubSources(all []pubengine.Server, fresh []pubengine.Server, source string) []pubengine.Server {
	kept := all[:0:0]
	for _, s := range all {
		if s.Source != source {
			kept = append(kept, s)
		}
	}
	return append(kept, fresh...)
}

// pubDedup removes servers whose ID repeats, the first of each winning.
func pubDedup(servers []pubengine.Server) []pubengine.Server {
	seen := make(map[string]bool, len(servers))
	out := servers[:0:0]
	for _, s := range servers {
		if seen[s.ID] {
			continue
		}
		seen[s.ID] = true
		out = append(out, s)
	}
	return out
}

// pubMaxServers caps the servers the config keeps: a live subscription can
// carry thousands of links, and a list that big turns the phone's sweep
// and the config's saves into their own stall. The source's order stands,
// so the first three hundred are kept.
const pubMaxServers = 300

// pubApplyFetch merges one subscription fetch into the config's public
// half: the URLs replace the saved ones, the subscriptions own the
// servers they produced (hand-pasted ones — whose source no subscription
// names — survive), and the selection survives only when its server
// still does. The answer says whether the running engine must pick the
// change up: its selected server is gone, so the engine restarts onto
// the next pick.
func pubApplyFetch(cfg *config.Config, urls []string, servers []pubengine.Server, states []pubengine.Subscription) bool {
	subNames := make(map[string]bool, len(states))
	for _, st := range states {
		subNames[st.Name] = true
	}
	kept := make([]pubengine.Server, 0, len(cfg.Public.Servers)+len(servers))
	for _, s := range cfg.Public.Servers {
		if !subNames[s.Source] {
			kept = append(kept, s)
		}
	}
	kept = pubDedup(append(kept, servers...))
	if len(kept) > pubMaxServers {
		kept = kept[:pubMaxServers]
	}
	selected := cfg.Public.Selected
	if selected != "" && !pubHasServer(kept, selected) {
		selected = ""
	}
	restart := pubEngineOn(*cfg) && selected != cfg.Public.Selected
	cfg.Public.Subscriptions = urls
	cfg.Public.Servers = kept
	cfg.Public.States = states
	cfg.Public.Selected = selected
	return restart
}

// publicDefaultsFill says the daemon fills the public half in the
// background (the first seed and the subscriptions' refresh). Tests
// turn it off, so no test's daemon reaches the sources or saves a
// config behind their back.
var publicDefaultsFill = true

// seedPublicDefaults fills and refreshes the public half in the
// background, once per start. A config that carries neither
// subscriptions nor servers — a first run, or a reset — is seeded with
// the default subscription (config.DefaultPublicSubscription), so the
// engine has servers to pick from the moment the user opens it.
// Subscriptions already carried are refreshed instead, so the server
// list follows its source without the user asking. A fetch that brings
// nothing (offline, or the source down) leaves the config alone: the
// last server list survives, and the next start tries again.
func (d *Daemon) seedPublicDefaults() {
	// The network may still be coming up (the phone's radio connects
	// after the process starts); wait for it here, quietly — the
	// engine's own state is not this wait's business.
	deadline := time.Now().Add(2 * time.Minute)
	for !networkConnected() {
		if time.Now().After(deadline) {
			return
		}
		select {
		case <-d.stop:
			return
		case <-time.After(5 * time.Second):
		}
	}
	cfg := d.config()
	urls := cfg.Public.Subscriptions
	if len(urls) == 0 && len(cfg.Public.Servers) == 0 {
		urls = []string{config.DefaultPublicSubscription}
	}
	if len(urls) == 0 {
		return
	}
	// The first default's servers stopped carrying traffic entirely —
	// every port opened and no tunnel behind any of them — so the
	// default moved to a live source, and a config that still carries
	// the dead one follows it. Subscriptions the user added stay.
	migrated := migratePublicSubscription(urls)
	if len(migrated) != len(urls) {
		logx.Info("the dead default subscription moves out; the live one takes its place urls=%d", len(migrated))
	}
	urls = migrated
	servers, states := pubengine.FetchAll(nil, urls)
	if len(servers) == 0 {
		return
	}
	restart := false
	err := d.savePublic(func(c *config.Config) {
		restart = pubApplyFetch(c, urls, servers, states)
	}, false)
	if err != nil {
		logx.Warn("the public subscriptions' refresh did not save err=%s", logx.Err(err))
		return
	}
	if restart {
		d.RequestRestart()
	}
	// A first visit (or one whose selection the cap dropped) gets a
	// server the engine really connects through: the fetched list's
	// first candidates get a tunnel probe and the first working one
	// becomes the selection.
	d.pickPublicSeed(servers)
	subNames := make(map[string]bool, len(states))
	for _, st := range states {
		subNames[st.Name] = true
	}
	n := len(servers)
	for _, s := range cfg.Public.Servers {
		if !subNames[s.Source] {
			n++
		}
	}
	logx.Info("public subscriptions refreshed urls=%d servers=%d", len(urls), n)
}

// migratePublicSubscription swaps the dead first default for the live one
// when the config carries it; subscriptions the user added by hand stay,
// and a list that holds other sources keeps them.
func migratePublicSubscription(urls []string) []string {
	out := make([]string, 0, len(urls)+1)
	for _, u := range urls {
		if strings.TrimSpace(u) == config.OldPublicSubscription {
			continue
		}
		out = append(out, u)
	}
	if len(out) == 0 {
		out = append(out, config.DefaultPublicSubscription)
	}
	return out
}

// pubServerName is a server's display name, with a fallback for links that
// carry none.
func pubServerName(s pubengine.Server) string {
	if name := strings.TrimSpace(s.Name); name != "" {
		return name
	}
	return net.JoinHostPort(s.Host, strconv.Itoa(s.Port))
}

// publicPings keeps the last ping sweep's latencies, by server ID, for the
// fastest-server pick and the server list.
var publicPings sync.Map

// pubProbeCandidates is how many of the sweep's fastest reachable servers
// get a real tunnel probe, and pubProbeTimeout bounds one probe: a TCP
// handshake that answers says nothing about the tunnel behind it — the
// dead default subscription's servers all opened their port and none of
// them carried a single byte, which the list then showed as healthy
// latencies while every connection through them died.
const (
	pubProbeCandidates = 16
	pubProbeTimeout    = 5 * time.Second
)

// probePublicTunnels rides the sweep's results: the fastest reachable
// servers — the selected one first, whatever its latency — each get a real
// sing-box start and a probe through it, and the ones whose tunnel never
// opens go back into the results as failures. The list's "down" then means
// "carries no traffic", the pick never lands on a hollow server, and the
// latencies that stand are ones a connection can really use.
func probePublicTunnels(servers []pubengine.Server, results map[string]pubengine.PingResult) {
	var cands []pubengine.Server
	for _, s := range servers {
		if res, ok := results[s.ID]; ok && res.Error == "" {
			cands = append(cands, s)
		}
	}
	sort.Slice(cands, func(i, j int) bool {
		return results[cands[i].ID].MS < results[cands[j].ID].MS
	})
	if len(cands) > pubProbeCandidates {
		cands = cands[:pubProbeCandidates]
	}
	probed := make(map[string]bool, len(cands))
	for _, s := range cands {
		probed[s.ID] = true
		rt, err := pubengine.Start(s)
		if err != nil {
			results[s.ID] = pubengine.PingResult{Error: err.Error()}
			continue
		}
		ctx, cancel := context.WithTimeout(context.Background(), pubProbeTimeout)
		err = rt.Probe(ctx)
		cancel()
		rt.Stop()
		if err != nil {
			results[s.ID] = pubengine.PingResult{Error: err.Error()}
		}
	}
	logx.Info("the public sweep's tunnel probes ran candidates=%d", len(probed))
}

// pickPublicSeed probes the freshly fetched servers — the list's order,
// the first few — and selects the first one whose tunnel really carries
// traffic, so a first visit's connect rides a live server instead of the
// list's first row. The user's own selection is never second-guessed.
func (d *Daemon) pickPublicSeed(servers []pubengine.Server) {
	if d.config().Public.Selected != "" {
		return
	}
	tried := 0
	for _, s := range servers {
		if tried >= pubProbeCandidates {
			return
		}
		tried++
		rt, err := pubengine.Start(s)
		if err != nil {
			continue
		}
		ctx, cancel := context.WithTimeout(context.Background(), pubProbeTimeout)
		err = rt.Probe(ctx)
		cancel()
		rt.Stop()
		if err != nil {
			continue
		}
		logx.Info("the public seed picked a working server host=%s port=%d", s.Host, s.Port)
		restart := false
		err = d.savePublic(func(c *config.Config) {
			if c.Public.Selected == "" {
				c.Public.Selected = s.ID
				restart = pubEngineOn(*c)
			}
		}, false)
		if err != nil {
			logx.Warn("the public seed's pick did not save err=%s", logx.Err(err))
			return
		}
		if restart {
			d.RequestRestart()
		}
		return
	}
	logx.Info("the public seed found no working server among the first tried=%d", tried)
}

// rememberPublicLatencies stores one sweep's results.
func rememberPublicLatencies(results map[string]pubengine.PingResult) {
	for id, res := range results {
		if res.Error == "" {
			publicPings.Store(id, res.MS)
		} else {
			publicPings.Store(id, int64(-1)) // known unreachable
		}
	}
}

// publicLatencies is what the last sweep knew; unreachable servers are
// absent, so a pick never lands on one.
func (d *Daemon) publicLatencies() map[string]int64 {
	out := make(map[string]int64)
	publicPings.Range(func(key, value any) bool {
		if ms, ok := value.(int64); ok && ms >= 0 {
			out[key.(string)] = ms
		}
		return true
	})
	return out
}

// pubOpener opens the connection test's tunnels through the public
// engine's runtime: the one method RunConnectionTest's opener needs, the
// same dial every client's tunnel takes.
type pubOpener struct{ rt *pubengine.Runtime }

func (o pubOpener) OpenTunnel(authority string) (net.Conn, error) {
	return o.rt.DialTCP(authority)
}

// pubConnectionTest runs the connection test through the running public
// engine and keeps the result for the status view, the way
// runConnectionTest does for the Firefox engine: the same stages, the
// public-IP check included, all of it through the user's own server.
func (d *Daemon) pubConnectionTest(engine *proxyEngine) proxy.ConnectionTestResult {
	result := proxy.RunConnectionTest(pubOpener{rt: engine.pub}, proxy.ConnectionTestURL, exitCheckTimeout, proxy.ConnectionTestTimeout)
	exit := result.Exit()
	d.mu.Lock()
	if d.engine == engine && !d.off {
		d.lastTest = &result
		if exit.IP() != "" {
			d.exit = &exit
		}
	}
	d.mu.Unlock()
	if !result.OK {
		logx.Warn("connection test failed reason=public err=%s", result.Error)
		return result
	}
	logx.Info("connection test passed reason=public total_ms=%d tunnel_ms=%d ipv4=%s place=%q",
		result.TotalMS, result.TunnelMS, result.ExitIPv4, exit.Place())
	return result
}

// publicProbeOK remembers whether the running public engine's last probe
// went through: the status page shows it, and a server that fails its
// first probe marks its latency so the pick skips it.
var publicProbeOK atomic.Bool
