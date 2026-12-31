title: Limits
lead: What a load test with Bloodrush does not do, and what limits its results.

## Machine limits

- Each connection needs a file descriptor. Raise the limit with `ulimit -n` before a test with more connections than it allows.
- With `--disable-keepalive`, closed connections occupy local ports for some time. A long test at a high rate can use up all of them.
- If Bloodrush uses all of its cores, it measures itself. Run it on another machine, or lower the rate.

## Protocols

`bloodrush load` uses HTTP/1.1 or, with `--http2`, HTTP/2, over TCP, TLS 1.3 or a unix socket. These are refused before anything is sent:

- `https://` URLs with `--insecure` or `--verify=no`, because the certificate is always verified
- `--http2` with `--disable-keepalive`
- `https://` proxies: the proxy itself is reached over plain HTTP or SOCKS5
- Digest authentication, because each request would need a challenge of its own

A single request supports Digest.

## Requests

- Requests differ only in the URL or the body, [from a file](rate#different-requests) or, for URLs, [at random](rate#random-urls).
- The URLs of a test must have the same scheme, host and port.
- Redirects are not followed. They are counted under their status code.
- Sessions are for single requests.
- Response bodies are counted and discarded, not decoded or checked.
