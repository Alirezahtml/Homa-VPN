// Package pubengine is the "public" (عمومی) engine: connections through
// servers the user brings, instead of Mozilla's relay. The servers come as
// subscription URLs or pasted links of the protocols the usual client apps
// speak (shadowsocks, VMess, VLESS, Trojan); sing-box carries them, in
// process, behind the same SOCKS5 entry the rest of the core serves, so the
// app, the VPN service, and tun2socks see no difference.
package pubengine

import (
        "crypto/sha256"
        "encoding/base64"
        "encoding/hex"
        "encoding/json"
        "errors"
        "fmt"
        "io"
        "net"
        "net/http"
        "net/url"
        "strconv"
        "strings"
        "sync"
        "time"
)

// ErrNoServers says the public engine has no server to connect through.
var ErrNoServers = errors.New("no public server to connect through: add a subscription or paste a link")

// Server is one connectable server of the public engine, whatever protocol
// it speaks. The fields are the union the four URI schemes carry; the
// builder of the sing-box config reads only the ones its protocol needs.
type Server struct {
        ID     string `json:"id"`
        Name   string `json:"name"`
        Proto  string `json:"proto"` // ss | vmess | vless | trojan
        Host   string `json:"host"`
        Port   int    `json:"port"`
        Source string `json:"source,omitempty"` // "manual" or the subscription's name

        // Secrets and identities.
        UUID     string `json:"uuid,omitempty"`     // vmess, vless
        Password string `json:"password,omitempty"` // ss, trojan
        Method   string `json:"method,omitempty"`   // ss cipher
        AlterID  int    `json:"alter_id,omitempty"` // vmess
        Flow     string `json:"flow,omitempty"`     // vless (xtls-rprx-vision)

        // Transport and TLS.
        Network     string `json:"network,omitempty"` // tcp, ws, grpc, http, h2, httpupgrade, quic
        Path        string `json:"path,omitempty"`    // ws path, http path, grpc service name
        HostHead    string `json:"host_header,omitempty"`
        TLS         string `json:"tls,omitempty"` // "tls", "reality", or ""
        SNI         string `json:"sni,omitempty"`
        Fingerprint string `json:"fingerprint,omitempty"` // uTLS fingerprint
        PublicKey   string `json:"public_key,omitempty"`  // reality
        ShortID     string `json:"short_id,omitempty"`    // reality
        Insecure    bool   `json:"insecure,omitempty"`
}

// key is what a server's identity hangs on: two servers that agree here are
// the same server, so a subscription refresh keeps the user's selection.
func (s Server) key() string {
        return strings.Join([]string{s.Proto, s.Host, strconv.Itoa(s.Port), s.UUID,
                s.Password, s.Method, strconv.Itoa(s.AlterID), s.Flow, s.Network,
                s.Path, s.HostHead, s.TLS, s.SNI, s.Fingerprint, s.PublicKey,
                s.ShortID, strconv.FormatBool(s.Insecure)}, "|")
}

// stamp computes the server's stable ID from its key.
func (s Server) stamp() Server {
        sum := sha256.Sum256([]byte(s.key()))
        s.ID = hex.EncodeToString(sum[:8])
        return s
}

// decodeMaybeBase64 decodes text that may be websafe or standard base64,
// with or without padding; plain text that is not base64 comes back as is.
func decodeMaybeBase64(text string) string {
        t := strings.TrimSpace(text)
        if t == "" || strings.Contains(t, "://") {
                return t
        }
        for _, enc := range []*base64.Encoding{
                base64.RawURLEncoding, base64.URLEncoding, base64.RawStdEncoding, base64.StdEncoding,
        } {
                if raw, err := enc.DecodeString(t); err == nil && len(raw) > 0 {
                        return string(raw)
                }
        }
        return t
}

// parseSS reads a SIP002 shadowsocks link: the userinfo is the websafe
// base64 of "cipher:password" (older links put the whole
// "cipher:pass@host:port" in one base64 body); the plugin parameter is not
// supported and its links are refused.
func parseSS(u *url.URL, name string) (Server, error) {
        s := Server{Proto: "ss", Name: name}
        host, port, err := net.SplitHostPort(u.Host)
        if err != nil {
                return s, fmt.Errorf("ss: the address has no port")
        }
        user := u.User.Username()
        if user == "" {
                // The whole body may be one base64 string: cipher:pass@host:port.
                plain := decodeMaybeBase64(strings.TrimPrefix(u.String(), "ss://"))
                if !strings.Contains(plain, "@") {
                        return s, fmt.Errorf("ss: no userinfo")
                }
                body, err := url.Parse("ss://" + plain)
                if err != nil {
                        return s, fmt.Errorf("ss: unreadable body")
                }
                host, port, err = net.SplitHostPort(body.Host)
                if err != nil {
                        return s, fmt.Errorf("ss: the address has no port")
                }
                user = body.User.Username()
        }
        cred := decodeMaybeBase64(user)
        method, password, found := strings.Cut(cred, ":")
        if !found || method == "" {
                return s, fmt.Errorf("ss: the userinfo is not cipher:password")
        }
        q := u.Query()
        if q.Get("plugin") != "" {
                return s, fmt.Errorf("ss: the plugin parameter is not supported")
        }
        s.Method, s.Password = method, password
        s.Host, s.Port = host, atoi(port)
        return s.stamp(), nil
}

// vmessLink is the JSON body of the v2rayN vmess links.
type vmessLink struct {
        Add  string      `json:"add"`
        Port json.Number `json:"port"`
        ID   string      `json:"id"`
        Aid  json.Number `json:"aid"`
        Net  string      `json:"net"`
        Host string      `json:"host"`
        Path string      `json:"path"`
        TLS  string      `json:"tls"`
        SNI  string      `json:"sni"`
        FP   string      `json:"fp"`
        PS   string      `json:"ps"`
}

// parseVmess reads a vmess link: the base64 of the v2rayN JSON.
func parseVmess(link string) (Server, error) {
        s := Server{Proto: "vmess"}
        body := decodeMaybeBase64(strings.TrimPrefix(link, "vmess://"))
        if body == "" || !strings.HasPrefix(body, "{") {
                return s, fmt.Errorf("vmess: the body is not a base64 JSON")
        }
        var l vmessLink
        if err := json.Unmarshal([]byte(body), &l); err != nil {
                return s, fmt.Errorf("vmess: unreadable JSON")
        }
        if l.Add == "" || l.ID == "" {
                return s, fmt.Errorf("vmess: no address or UUID")
        }
        s.Host, s.Port = l.Add, atoi(l.Port.String())
        s.UUID, s.AlterID = l.ID, atoi(l.Aid.String())
        s.Network = strings.ToLower(l.Net)
        s.HostHead, s.Path = l.Host, l.Path
        if l.TLS == "tls" {
                s.TLS = "tls"
        }
        s.SNI, s.Fingerprint = l.SNI, l.FP
        s.Name = l.PS
        return s.stamp(), nil
}

// parseVLESS reads a vless link: uuid@host:port with the transport and TLS
// in the query. security=reality carries the reality keys.
func parseVLESS(u *url.URL, name string) (Server, error) {
        s := Server{Proto: "vless", Name: name, UUID: u.User.Username()}
        if s.UUID == "" {
                return s, fmt.Errorf("vless: no UUID")
        }
        host, port, err := net.SplitHostPort(u.Host)
        if err != nil {
                return s, fmt.Errorf("vless: the address has no port")
        }
        s.Host, s.Port = host, atoi(port)
        q := u.Query()
        s.Network = strings.ToLower(q.Get("type"))
        s.Path = q.Get("path")
        if s.Network == "grpc" {
                s.Path = q.Get("serviceName")
        }
        s.HostHead = q.Get("host")
        s.SNI, s.Fingerprint = q.Get("sni"), q.Get("fp")
        s.Flow = q.Get("flow")
        switch strings.ToLower(q.Get("security")) {
        case "tls":
                s.TLS = "tls"
        case "reality":
                s.TLS = "reality"
                s.PublicKey, s.ShortID = q.Get("pbk"), q.Get("sid")
        }
        s.Insecure = isTrue(q.Get("allowInsecure")) || isTrue(q.Get("insecure"))
        return s.stamp(), nil
}

// parseTrojan reads a trojan link: password@host:port; Trojan always runs
// over TLS.
func parseTrojan(u *url.URL, name string) (Server, error) {
        s := Server{Proto: "trojan", Name: name, TLS: "tls"}
        s.Password = u.User.Username()
        if s.Password == "" {
                return s, fmt.Errorf("trojan: no password")
        }
        host, port, err := net.SplitHostPort(u.Host)
        if err != nil {
                return s, fmt.Errorf("trojan: the address has no port")
        }
        s.Host, s.Port = host, atoi(port)
        q := u.Query()
        s.Network = strings.ToLower(q.Get("type"))
        s.Path = q.Get("path")
        if s.Network == "grpc" {
                s.Path = q.Get("serviceName")
        }
        s.HostHead = q.Get("host")
        s.SNI, s.Fingerprint = q.Get("sni"), q.Get("fp")
        s.Insecure = isTrue(q.Get("allowInsecure")) || isTrue(q.Get("insecure"))
        return s.stamp(), nil
}

// ParseLink reads one server link of any of the four schemes. name is the
// display name used when the link itself does not carry one; a link with
// no name of its own takes its fragment (the part after #), else the
// caller's name.
func ParseLink(link string, name string) (Server, error) {
        link = strings.TrimSpace(link)
        empty := Server{}
        if name == "" {
                if i := strings.LastIndex(link, "#"); i > 0 {
                        if unescaped, err := url.PathUnescape(link[i+1:]); err == nil {
                                name = unescaped
                        }
                }
        }
        switch {
        case strings.HasPrefix(link, "ss://"):
                u, err := url.Parse(link)
                if err != nil {
                        return empty, fmt.Errorf("ss: unreadable link")
                }
                return parseSS(u, name)
        case strings.HasPrefix(link, "vmess://"):
                return parseVmess(link)
        case strings.HasPrefix(link, "vless://"):
                u, err := url.Parse(link)
                if err != nil {
                        return empty, fmt.Errorf("vless: unreadable link")
                }
                return parseVLESS(u, name)
        case strings.HasPrefix(link, "trojan://"):
                u, err := url.Parse(link)
                if err != nil {
                        return empty, fmt.Errorf("trojan: unreadable link")
                }
                return parseTrojan(u, name)
        default:
                return empty, fmt.Errorf("the link is not ss, vmess, vless, or trojan")
        }
}

// ParseList reads the lines of a subscription body or a pasted text: each
// line is one server link. Comments and lines that are not links are
// skipped; every readable line becomes a server. A whole-body base64 (the
// usual subscription shape) is decoded first.
func ParseList(body string, source string) (servers []Server, skipped int) {
        text := decodeMaybeBase64(body)
        for _, line := range strings.Split(text, "\n") {
                line = strings.TrimSpace(line)
                if line == "" || strings.HasPrefix(line, "#") || strings.HasPrefix(line, "//") {
                        continue
                }
                if !strings.Contains(line, "://") {
                        skipped++
                        continue
                }
                name := ""
                if i := strings.LastIndex(line, "#"); i > 0 {
                        if unescaped, err := url.PathUnescape(line[i+1:]); err == nil {
                                name = unescaped
                        }
                }
                s, err := ParseLink(line, name)
                if err != nil {
                        skipped++
                        continue
                }
                if s.Name == "" {
                        s.Name = net.JoinHostPort(s.Host, strconv.Itoa(s.Port))
                }
                s.Source = source
                servers = append(servers, s)
        }
        return servers, skipped
}

// fetchSubscription downloads one subscription URL and parses its servers.
func fetchSubscription(client *http.Client, rawURL string) ([]Server, error) {
        if !strings.HasPrefix(rawURL, "http://") && !strings.HasPrefix(rawURL, "https://") {
                return nil, fmt.Errorf("the subscription URL must be http or https")
        }
        req, err := http.NewRequest(http.MethodGet, rawURL, nil)
        if err != nil {
                return nil, err
        }
        req.Header.Set("User-Agent", "Homa-VPN/2.2 (android) public-engine")
        resp, err := client.Do(req)
        if err != nil {
                return nil, err
        }
        defer resp.Body.Close()
        if resp.StatusCode != http.StatusOK {
                return nil, fmt.Errorf("%s", resp.Status)
        }
        body, err := io.ReadAll(io.LimitReader(resp.Body, 4<<20))
        if err != nil {
                return nil, err
        }
        servers, _ := ParseList(string(body), subName(rawURL))
        if len(servers) == 0 {
                return nil, fmt.Errorf("the subscription holds no readable server")
        }
        return servers, nil
}

// subName names a subscription after its host, never its full URL.
func subName(rawURL string) string {
        if u, err := url.Parse(rawURL); err == nil && u.Host != "" {
                return u.Host
        }
        return "subscription"
}

// Subscription is one saved subscription URL and how its last fetch went.
type Subscription struct {
        URL     string `json:"url"`
        Name    string `json:"name"`
        Error   string `json:"error,omitempty"`
        Fetched bool   `json:"fetched"` // the last fetch produced servers
}

// FetchAll reads every subscription, with the ones that fail reported
// rather than failing the rest.
func FetchAll(client *http.Client, urls []string) (servers []Server, subs []Subscription) {
        if client == nil {
                client = &http.Client{Timeout: 20 * time.Second}
        }
        var mu sync.Mutex
        var out []Server
        results := make([]Subscription, len(urls))
        var wg sync.WaitGroup
        for i, raw := range urls {
                raw = strings.TrimSpace(raw)
                if raw == "" {
                        continue
                }
                sub := Subscription{URL: raw, Name: subName(raw)}
                wg.Add(1)
                go func(i int, raw string, sub Subscription) {
                        defer wg.Done()
                        got, err := fetchSubscription(client, raw)
                        if err != nil {
                                sub.Error = err.Error()
                        } else {
                                sub.Fetched = true
                                mu.Lock()
                                out = append(out, got...)
                                mu.Unlock()
                        }
                        results[i] = sub
                }(i, raw, sub)
        }
        wg.Wait()
        return out, results
}

// atoi parses a port that may come as a number or a string; 0 when it
// cannot, and the caller's validation refuses a server without a port.
func atoi(s string) int {
        n, _ := strconv.Atoi(strings.TrimSpace(s))
        return n
}

// isTrue reads a query flag's yes forms.
func isTrue(v string) bool {
        switch strings.ToLower(v) {
        case "1", "true", "yes", "on":
                return true
        }
        return false
}
