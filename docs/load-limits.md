title: Limits
lead: What a load test with Bloodrush does not do, and what limits its results.

## Machine limits

- Each connection needs a file descriptor. Raise the limit with `ulimit -n` before a test with more connections than it allows.
- With `--disable-keepalive`, closed connections occupy local ports for some time. A long test at a high rate can use up all of them.
- If Bloodrush uses all of its cores, it measures itself. Run it on another machine, or lower the rate.

## Protocols

`bloodrush load` uses HTTP/1.1, over plain TCP or TLS 1.3. These are refused before anything is sent:

- `https://` URLs through a proxy
- `https://` URLs with `--insecure` or `--verify=no`, because the certificate is always verified
- `--http2`
- `--unix-socket`
- SOCKS5 and `https://` proxies; an `http://` proxy works for `http://` URLs
- Digest authentication, because each request would need a challenge of its own

A single request supports HTTPS through a proxy, HTTP/2, unix sockets, SOCKS5 and Digest.

## Requests

- Every request of a test is the same. URLs from a file, random URLs and bodies that change from line to line are not supported.
- Redirects are not followed. They are counted under their status code.
- Sessions are for single requests.
- Response bodies are counted and discarded, not decoded or checked.
