package pubengine

import (
	"bufio"
	"context"
	"fmt"
	"net"
	"net/http"
	"strconv"
	"sync"
	"time"

	"github.com/armanlife/arman-vpn-client/core/internal/tun"
)

// dialTimeout bounds a single dial through the engine, and the probe's
// wait for the inbound port to open.
const dialTimeout = 10 * time.Second

// sleepShort is the pause between the port probes; short, since the port
// is already open when Start returns.
func sleepShort() { time.Sleep(20 * time.Millisecond) }

// probeTarget is the plain-HTTP endpoint whose 204 answers "traffic goes
// through the server": the same check the usual clients make.
const probeTarget = "www.gstatic.com:80"

// DialTCP opens a connection to target ("host:port") through the engine:
// a SOCKS5 dial into the mixed inbound, which sends it out through the
// server's protocol.
func (r *Runtime) DialTCP(target string) (net.Conn, error) {
	if r == nil {
		return nil, fmt.Errorf("the engine is not running")
	}
	dialer, err := tun.SOCKS5Dialer(r.addr, "", "")
	if err != nil {
		return nil, err
	}
	ctx, cancel := context.WithTimeout(context.Background(), dialTimeout)
	defer cancel()
	return dialer(ctx, target)
}

// DialUDP opens a UDP association through the engine. The caller keeps it:
// Send names each packet's target, Recv reads the replies, and the
// association lives while its control connection does.
func (r *Runtime) DialUDP(ctx context.Context) (*tun.UDPAssociation, error) {
	if r == nil {
		return nil, fmt.Errorf("the engine is not running")
	}
	return tun.SOCKS5Associate(ctx, r.addr, "", "")
}

// Probe sends one HTTP request to the probe target through the engine and
// reports whether the answer came back: the real "connected" of the
// public engine, since sing-box starting says nothing about the server.
func (r *Runtime) Probe(ctx context.Context) error {
	conn, err := r.DialTCP(probeTarget)
	if err != nil {
		return fmt.Errorf("the engine did not answer locally: %s", err)
	}
	defer conn.Close()
	if deadline, ok := ctx.Deadline(); ok {
		_ = conn.SetDeadline(deadline)
	}
	req := "GET /generate_204 HTTP/1.1\r\nHost: www.gstatic.com\r\n" +
		"User-Agent: Homa-VPN\r\nConnection: close\r\n\r\n"
	if _, err := conn.Write([]byte(req)); err != nil {
		return fmt.Errorf("the probe did not go out: %s", err)
	}
	resp, err := http.ReadResponse(bufio.NewReader(conn), nil)
	if err != nil {
		return fmt.Errorf("the server did not answer the probe: %s", err)
	}
	defer resp.Body.Close()
	if resp.StatusCode == http.StatusNoContent || resp.StatusCode == http.StatusOK {
		return nil
	}
	return fmt.Errorf("the probe came back with %s", resp.Status)
}

// Ping measures how long one TCP handshake to the server takes. It is the
// latency the server list shows, not a reachability promise: a server may
// accept TCP and still fail the tunnel's handshake.
func Ping(s Server, timeout time.Duration) (int64, error) {
	if timeout <= 0 {
		timeout = 4 * time.Second
	}
	addr := net.JoinHostPort(s.Host, strconv.Itoa(s.Port))
	start := time.Now()
	conn, err := net.DialTimeout("tcp", addr, timeout)
	if err != nil {
		return 0, err
	}
	_ = conn.Close()
	return time.Since(start).Milliseconds(), nil
}

// pingConcurrency caps a sweep's simultaneous dials. A phone's radio
// turns hundreds of parallel handshakes into stalls — a subscription can
// carry hundreds of servers —, and a sweep that finishes beats one that
// times out in its own crowd.
const pingConcurrency = 32

// PingAll pings every server at once, with each one's latency or error.
func PingAll(servers []Server, timeout time.Duration) map[string]PingResult {
	out := make(map[string]PingResult, len(servers))
	var mu sync.Mutex
	var wg sync.WaitGroup
	sem := make(chan struct{}, pingConcurrency)
	for _, s := range servers {
		s := s
		if s.ID == "" {
			continue
		}
		wg.Add(1)
		go func() {
			defer wg.Done()
			sem <- struct{}{}
			defer func() { <-sem }()
			ms, err := Ping(s, timeout)
			res := PingResult{MS: ms}
			if err != nil {
				res.Error = err.Error()
			}
			mu.Lock()
			out[s.ID] = res
			mu.Unlock()
		}()
	}
	wg.Wait()
	return out
}

// PingResult is one server's latency in GET /api/public/ping's answer.
type PingResult struct {
	MS    int64  `json:"ms,omitempty"`
	Error string `json:"error,omitempty"`
}
