package pubengine

import (
	"context"
	"encoding/json"
	"fmt"
	"net"
	"strconv"
	"sync"

	sb "github.com/sagernet/sing-box"
	"github.com/sagernet/sing-box/include"
	"github.com/sagernet/sing-box/option"
	sjson "github.com/sagernet/sing/common/json"
)

// Runtime is one running sing-box instance carrying the chosen server.
// It serves SOCKS5 (with HTTP CONNECT) on a loopback port of its own; the
// core's SOCKS entry hands connections to that port, and sing-box speaks
// the server's protocol.
type Runtime struct {
	mu       sync.Mutex
	instance *sb.Box
	addr     string
	server   Server
}

// jsonMap keeps the config builder readable: every value is what the JSON
// carries.
type jsonMap = map[string]any

// pickPort finds a free loopback port for the mixed inbound. There is a
// small race between closing the probe listener and sing-box opening its
// own; a start that loses the race is retried with a new port.
func pickPort() (int, error) {
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		return 0, err
	}
	port := ln.Addr().(*net.TCPAddr).Port
	_ = ln.Close()
	return port, nil
}

// transportName maps the link names of the V2Ray transports to sing-box's.
func transportName(net string) string {
	switch net {
	case "h2":
		return "http"
	case "tcp", "", "none":
		return ""
	default:
		return net // ws, grpc, http, httpupgrade, quic go by their name
	}
}

// transportObject is the V2Ray transport of vmess/vless/trojan. Plain TCP
// has NO transport object at all — sing-box rejects a "tcp" type — so
// tcp (and anything unknown) comes back nil. h2 is the V2Ray name of what
// sing-box calls http.
func transportObject(s Server) jsonMap {
	switch transportName(s.Network) {
	case "ws":
		t := jsonMap{"type": "ws"}
		if s.Path != "" {
			t["path"] = s.Path
		}
		if s.HostHead != "" {
			t["headers"] = jsonMap{"Host": s.HostHead}
		}
		return t
	case "http":
		t := jsonMap{"type": "http"}
		if s.HostHead != "" {
			t["host"] = []string{s.HostHead}
		}
		if s.Path != "" {
			t["path"] = s.Path
		}
		return t
	case "grpc":
		t := jsonMap{"type": "grpc"}
		if s.Path != "" {
			t["service_name"] = s.Path
		}
		return t
	case "quic":
		return jsonMap{"type": "quic"}
	case "httpupgrade":
		t := jsonMap{"type": "httpupgrade"}
		if s.HostHead != "" {
			t["host"] = s.HostHead
		}
		if s.Path != "" {
			t["path"] = s.Path
		}
		return t
	}
	return nil
}

// tlsObject is the TLS of an outbound; nil when the server has none.
// Reality needs uTLS, and its fingerprint when the link names one.
func tlsObject(s Server) jsonMap {
	switch s.TLS {
	case "tls":
		t := jsonMap{"enabled": true, "server_name": tlsName(s)}
		if s.Insecure {
			t["insecure"] = true
		}
		if s.Fingerprint != "" {
			t["utls"] = jsonMap{"enabled": true, "fingerprint": s.Fingerprint}
		}
		return t
	case "reality":
		t := jsonMap{"enabled": true, "server_name": tlsName(s)}
		t["reality"] = jsonMap{"enabled": true, "public_key": s.PublicKey, "short_id": s.ShortID}
		fp := s.Fingerprint
		if fp == "" {
			fp = "chrome"
		}
		t["utls"] = jsonMap{"enabled": true, "fingerprint": fp}
		return t
	}
	return nil
}

// tlsName is the SNI the TLS handshake names: the link's SNI, else the
// server's address.
func tlsName(s Server) string {
	if s.SNI != "" {
		return s.SNI
	}
	return s.Host
}

// outboundObject is the single "proxy-out" outbound: one server, one
// protocol, the only part that differs between servers.
func outboundObject(s Server) (jsonMap, error) {
	out := jsonMap{"tag": "proxy-out"}
	switch s.Proto {
	case "ss":
		if s.Method == "" || s.Password == "" {
			return nil, fmt.Errorf("ss: no cipher or password")
		}
		out["type"] = "shadowsocks"
		out["server"], out["server_port"] = s.Host, s.Port
		out["method"], out["password"] = s.Method, s.Password
	case "vmess":
		if s.UUID == "" {
			return nil, fmt.Errorf("vmess: no UUID")
		}
		out["type"] = "vmess"
		out["server"], out["server_port"] = s.Host, s.Port
		out["uuid"], out["alter_id"] = s.UUID, s.AlterID
		out["security"] = "auto"
		if t := transportObject(s); t != nil {
			out["transport"] = t
		}
		if t := tlsObject(s); t != nil {
			out["tls"] = t
		}
	case "vless":
		if s.UUID == "" {
			return nil, fmt.Errorf("vless: no UUID")
		}
		out["type"] = "vless"
		out["server"], out["server_port"] = s.Host, s.Port
		out["uuid"] = s.UUID
		// sing-box has no "encryption" field on VLESS — the link's
		// encryption=none is a V2Ray concept and simply is not emitted.
		// flow needs TLS (xtls-rprx-vision runs under it).
		if t := tlsObject(s); t != nil {
			if s.Flow != "" {
				out["flow"] = s.Flow
			}
			out["tls"] = t
		}
		if t := transportObject(s); t != nil {
			out["transport"] = t
		}
	case "trojan":
		if s.Password == "" {
			return nil, fmt.Errorf("trojan: no password")
		}
		out["type"] = "trojan"
		out["server"], out["server_port"] = s.Host, s.Port
		out["password"] = s.Password
		t := tlsObject(s)
		if t == nil {
			// Trojan always runs over TLS, even when the link said none.
			t = jsonMap{"enabled": true, "server_name": tlsName(s)}
		}
		out["tls"] = t
		if t := transportObject(s); t != nil {
			out["transport"] = t
		}
	default:
		return nil, fmt.Errorf("the protocol %q is not supported", s.Proto)
	}
	return out, nil
}

// buildConfig is the whole sing-box config around ONE outbound: local DNS
// for the servers' own names, DoH to 1.1.1.1 through the tunnel for the
// rest, one mixed inbound on the loopback port, everything routed to
// proxy-out.
func buildConfig(s Server, port int) (string, error) {
	out, err := outboundObject(s)
	if err != nil {
		return "", err
	}
	root := jsonMap{
		"log": jsonMap{"level": "warn"},
		"dns": jsonMap{
			"servers": []jsonMap{
				{"tag": "local-dns", "type": "local"},
				{"tag": "remote-dns", "type": "https", "server": "1.1.1.1",
					"server_port": 443, "detour": "proxy-out"},
			},
			"final":    "remote-dns",
			"strategy": "prefer_ipv4",
		},
		"inbounds": []jsonMap{
			{"type": "mixed", "tag": "mixed-in", "listen": "127.0.0.1",
				"listen_port": port},
		},
		"outbounds": []jsonMap{out, {"type": "direct", "tag": "direct-out"}},
		"route": jsonMap{
			"final":                   "proxy-out",
			"auto_detect_interface":   true,
			"default_domain_resolver": "local-dns",
		},
	}
	raw, err := json.Marshal(root)
	if err != nil {
		return "", err
	}
	return string(raw), nil
}

// engineContext is the context sing-box needs: its registries for the
// inbound, outbound, and DNS transport types, and the file paths its
// services may write (none do: the cache file is off).
func engineContext() context.Context {
	ctx := context.Background()
	return sb.Context(ctx,
		include.InboundRegistry(),
		include.OutboundRegistry(),
		include.EndpointRegistry(),
		include.DNSTransportRegistry(),
		include.ServiceRegistry(),
		include.CertificateProviderRegistry(),
	)
}

// Start builds the config for server, starts sing-box, and waits for its
// inbound to accept. Three tries absorb the port race of pickPort.
func Start(server Server) (*Runtime, error) {
	if server.Host == "" || server.Port == 0 {
		return nil, fmt.Errorf("the server has no address or port")
	}
	var lastErr error
	for attempt := 0; attempt < 3; attempt++ {
		port, err := pickPort()
		if err != nil {
			return nil, err
		}
		raw, err := buildConfig(server, port)
		if err != nil {
			return nil, err
		}
		ctx := engineContext()
		opts, err := sjson.UnmarshalExtendedContext[option.Options](ctx, []byte(raw))
		if err != nil {
			return nil, fmt.Errorf("the server's settings are not valid: %s", err)
		}
		instance, err := sb.New(sb.Options{Context: ctx, Options: opts})
		if err != nil {
			return nil, fmt.Errorf("the server's settings are not valid: %s", err)
		}
		if err := instance.Start(); err != nil {
			instance.Close()
			lastErr = fmt.Errorf("the engine did not start: %s", err)
			continue
		}
		addr := net.JoinHostPort("127.0.0.1", strconv.Itoa(port))
		if err := waitListening(addr); err != nil {
			instance.Close()
			return nil, err
		}
		return &Runtime{instance: instance, addr: addr, server: server}, nil
	}
	return nil, lastErr
}

// waitListening confirms the inbound answers before anything dials it.
func waitListening(addr string) error {
	for i := 0; i < 50; i++ {
		conn, err := net.DialTimeout("tcp", addr, dialTimeout)
		if err == nil {
			_ = conn.Close()
			return nil
		}
		sleepShort()
	}
	return fmt.Errorf("the engine's local port did not open")
}

// Addr is where the core's SOCKS entry dials into: the engine's mixed
// inbound on loopback.
func (r *Runtime) Addr() string {
	return r.addr
}

// Server is the server this runtime carries.
func (r *Runtime) Server() Server {
	return r.server
}

// Stop ends sing-box and releases everything it holds. It is safe to call
// twice and on a nil runtime.
func (r *Runtime) Stop() {
	if r == nil {
		return
	}
	r.mu.Lock()
	defer r.mu.Unlock()
	if r.instance != nil {
		r.instance.Close()
		r.instance = nil
	}
}
