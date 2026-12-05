package pubengine

import (
	"context"
	"strings"
	"testing"
	"time"
)

// TestRuntimeStartsAndDials starts sing-box with a real config for a
// shadowsocks server that does not exist: the instance must start (the
// config shape is valid for this sing-box), serve its inbound, and the
// dial through it must fail with the server's refusal — not a config
// error.
func TestRuntimeStartsAndDials(t *testing.T) {
	s := Server{
		Proto: "ss", Name: "unreachable",
		Host: "127.0.0.1", Port: 1, // nothing listens there
		Method: "aes-128-gcm", Password: "not-a-real-password",
	}
	rt, err := Start(s)
	if err != nil {
		t.Fatalf("sing-box did not start: %s", err)
	}
	defer rt.Stop()
	if !strings.HasPrefix(rt.Addr(), "127.0.0.1:") {
		t.Fatalf("the inbound is not on loopback: %s", rt.Addr())
	}
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	if err := rt.Probe(ctx); err == nil {
		t.Fatalf("the probe went through a server that does not exist")
	} else if strings.Contains(err.Error(), "not valid") {
		t.Fatalf("the config shape was rejected: %s", err)
	}
	// A second Start must end cleanly, and Stop twice must be safe.
	rt.Stop()
}

// TestBuildConfigProtocols builds the config of every protocol and checks
// the shape the sing-box version wants: reality under vless keeps uTLS,
// trojan always has TLS, and TCP has no transport object.
func TestBuildConfigProtocols(t *testing.T) {
	base := Server{Host: "s.example.com", Port: 443}
	cases := []struct {
		name   string
		server Server
		want   []string
		not    []string
	}{
		{"ss", Server{Proto: "ss", Method: "aes-128-gcm", Password: "p"}, []string{`"shadowsocks"`}, nil},
		{"vmess-tcp", Server{Proto: "vmess", UUID: "u", Network: "tcp"}, []string{`"vmess"`}, []string{`"transport"`}},
		{"vless-reality", Server{Proto: "vless", UUID: "u", TLS: "reality", PublicKey: "k", ShortID: "s", Network: "tcp"},
			[]string{`"reality"`, `"utls"`}, []string{`"transport"`}},
		{"trojan-ws", Server{Proto: "trojan", Password: "p", Network: "ws", Path: "/w"}, []string{`"trojan"`, `"tls"`, `"ws"`}, nil},
	}
	for _, c := range cases {
		c.server.Host, c.server.Port = base.Host, base.Port
		raw, err := buildConfig(c.server, 20000)
		if err != nil {
			t.Fatalf("%s: %s", c.name, err)
		}
		for _, want := range c.want {
			if !strings.Contains(raw, want) {
				t.Fatalf("%s: the config lacks %s: %s", c.name, want, raw)
			}
		}
		for _, forbidden := range c.not {
			if strings.Contains(raw, forbidden) {
				t.Fatalf("%s: the config must not hold %s: %s", c.name, forbidden, raw)
			}
		}
	}
}
