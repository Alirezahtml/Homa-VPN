package service

import (
	"context"
	"errors"
	"net"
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

// publicProbeOK remembers whether the running public engine's last probe
// went through: the status page shows it, and a server that fails its
// first probe marks its latency so the pick skips it.
var publicProbeOK atomic.Bool
