title: Coming from oha
lead: `bloodrush load` uses the option names of oha for the test, and the syntax of HTTPie for the request.

```sh
bloodrush load -z 30s -c 100 -q 500 --latency-correction :8080/users
```

## The same

- `-n`, `-c`, `-z`, `-q` and `-t`, with the same defaults
- `--burst-delay`, `--burst-rate`, `-w`, `--urls-from-file` and `-Z`
- `--rand-regex-url`, `--max-repeat` and `--dump-urls`
- `--proxy-header` and `--stats-success-breakdown`
- `--http2` with `-p`, `--unix-socket`, `--connect-to`, `--ipv4` and `--ipv6`
- `--latency-correction`, `--disable-keepalive`, `--connect-timeout` and `--worker-threads`
- `--output-format` with `text`, `json`, `csv` and `quiet`, and `-o`
- The live view, with the keys `-`, `+`, `a` and `q`, and `--no-tui`, `--fps`, `--no-color` and `--time-unit`, `-u`

## The request

Options that describe the request are replaced by a method, [headers and data](request-data):

| oha | Bloodrush |
|---|---|
| `-m POST` | `POST` before the URL |
| `-H "X-Team: core"` | `X-Team:core` after the URL |
| `-A application/json` | `Accept:application/json` |
| `-T text/plain` | `Content-Type:text/plain` |
| `-d TEXT` | `--raw=TEXT` |
| `-D PATH` | `@PATH` |
| `-F name=value` | `--multipart` and `name=value` |
| `--host NAME` | `Host:NAME` |
| `-x URL` | `--proxy=http:URL` |
| `-r 5` | `--follow --max-redirects=5` |

These two commands send the same request:

```text
oha -m POST -H "X-Team: core" -d '{"name": "Ada"}' \
  -T application/json http://localhost:8080/users
```

```sh
bloodrush load POST :8080/users X-Team:core name=Ada
```

> `-A` and `-x` exist in both tools with different meanings. In Bloodrush, `-A` is the authentication type and `-x` compresses the body.

## Different

- `-n` and `-z` cannot be combined. In oha, `-z` overrides `-n`.
- `Requests/sec` counts only requests with a response. oha counts failed requests too, so its value is higher when connections fail.
- The URLs of `--urls-from-file` must have the same scheme, host and port. They and the lines of `-Z` are sent in turn; oha picks them at random.
- `--rand-regex-url` makes up to 10,000 URLs before the test, which take turns. oha makes one for each request.
- `-w` waits until every running request has ended. `-t` limits how long that takes.
- Redirects are counted. `--follow` follows them on the same server, and `--max-redirects=N` stands for `--redirect N`. oha follows up to 10 by default.
- `load` must be the first argument.
- By default, Bloodrush uses at most 3 threads, or 6 for `https://`. oha uses one for each physical core.

## Not available

- `--insecure`: certificates are always verified. `--verify=PATH` replaces `--cacert`, and trusts only that file.
- TLS 1.2, HTTP/3 and client certificates
- `--proxy-http2`: HTTP/2 to the proxy itself. HTTP/2 to the server works through a proxy.
- AWS signatures, `--db-url` and `--no-pre-lookup`

An option that is not available is refused with a message, never ignored.
