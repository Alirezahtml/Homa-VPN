package pubengine

import (
        "encoding/base64"
        "testing"
)

// A v2rayN vmess link: the base64 of the JSON with the usual fields.
const vmessJSON = "ewogInYiOiAiMiIsCiAicHMiOiAidGVzdCB2bWVzcyIsCiAiYWRkIjogInZtZXNzLmV4YW1wbGUuY29tIiwKICJwb3J0IjogIjQ0MyIsCiAiaWQiOiAiMTIzNDU2NzgtOWFiYy00ZGVmLTkwMTItMzQ1Njc4OWFiY2RlIiwKICJhaWQiOiAiMCIsCiAibmV0IjogIndzIiwKICJob3N0IjogImNkbi5leGFtcGxlLmNvbSIsCiAicGF0aCI6ICIvcGF0aCIsCiAidGxzIjogInRscyIsCiAic25pIjogInNuaS5leGFtcGxlLmNvbSIKfQ=="

func TestParseVmess(t *testing.T) {
        s, err := ParseLink("vmess://"+vmessJSON, "")
        if err != nil {
                t.Fatalf("vmess link refused: %s", err)
        }
        if s.Proto != "vmess" || s.Host != "vmess.example.com" || s.Port != 443 {
                t.Fatalf("wrong address %+v", s)
        }
        if s.UUID != "12345678-9abc-4def-9012-3456789abcde" || s.AlterID != 0 {
                t.Fatalf("wrong identity %+v", s)
        }
        if s.Network != "ws" || s.Path != "/path" || s.HostHead != "cdn.example.com" {
                t.Fatalf("wrong transport %+v", s)
        }
        if s.TLS != "tls" || s.SNI != "sni.example.com" {
                t.Fatalf("wrong TLS %+v", s)
        }
        if s.Name != "test vmess" {
                t.Fatalf("wrong name %q", s.Name)
        }
        if s.ID == "" {
                t.Fatalf("the server has no ID")
        }
}

func TestParseVLESSReality(t *testing.T) {
        link := "vless://11112222-3333-4444-5555-666677778888@reality.example.com:443" +
                "?encryption=none&security=reality&sni=www.microsoft.com&fp=chrome&pbk=PUBKEY123" +
                "&sid=ab12&type=tcp&flow=xtls-rprx-vision#Reality%20server"
        s, err := ParseLink(link, "")
        if err != nil {
                t.Fatalf("vless link refused: %s", err)
        }
        if s.TLS != "reality" || s.PublicKey != "PUBKEY123" || s.ShortID != "ab12" {
                t.Fatalf("wrong reality %+v", s)
        }
        if s.Flow != "xtls-rprx-vision" || s.SNI != "www.microsoft.com" || s.Fingerprint != "chrome" {
                t.Fatalf("wrong TLS details %+v", s)
        }
        if s.Name != "Reality server" {
                t.Fatalf("wrong name %q", s.Name)
        }
}

func TestParseTrojanAndSS(t *testing.T) {
        tj, err := ParseLink("trojan://hunter2@tj.example.com:443?sni=tj.example.com&type=ws&path=%2Fws#troj", "")
        if err != nil {
                t.Fatalf("trojan link refused: %s", err)
        }
        if tj.Proto != "trojan" || tj.Password != "hunter2" || tj.Port != 443 || tj.TLS != "tls" {
                t.Fatalf("wrong trojan %+v", tj)
        }
        if tj.Network != "ws" || tj.Path != "/ws" {
                t.Fatalf("wrong trojan transport %+v", tj)
        }
        // SIP002: the websafe base64 of "aes-128-gcm:secretpass" without padding.
        link := "ss://YWVzLTEyOC1nY206c2VjcmV0cGFzcw@ss.example.com:8388#ss%20node"
        ss, err := ParseLink(link, "")
        if err != nil {
                t.Fatalf("ss link refused: %s", err)
        }
        if ss.Method != "aes-128-gcm" || ss.Password != "secretpass" || ss.Host != "ss.example.com" || ss.Port != 8388 {
                t.Fatalf("wrong ss %+v", ss)
        }
}

func TestParseListSubBody(t *testing.T) {
        // A subscription body: whole-body base64 of two links and one comment.
        links := "vless://11112222-3333-4444-5555-666677778888@a.example.com:443#one\n" +
                "trojan://hunter2@b.example.com:443?sni=b.example.com#two\n" +
                "# a comment\n" +
                "not a link\n"
        body := base64Of(links)
        servers, skipped := ParseList(body, "sub.example.com")
        if len(servers) != 2 || skipped != 1 {
                t.Fatalf("got %d servers, skipped %d", len(servers), skipped)
        }
        if servers[0].Source != "sub.example.com" || servers[0].Name != "one" {
                t.Fatalf("wrong source or name %+v", servers[0])
        }
}

func TestFetchAllValidation(t *testing.T) {
        // Non-http URLs are refused before any request goes out.
        _, states := FetchAll(nil, []string{"ftp://nope.example.com/sub"})
        if len(states) != 1 || states[0].Error == "" {
                t.Fatalf("a non-http subscription URL was not refused: %+v", states)
        }
}

// base64Of is the whole-body encoding subscriptions use: websafe, no padding.
func base64Of(s string) string {
        return base64.RawURLEncoding.EncodeToString([]byte(s))
}
