title: Coming from oha
lead: `bloodrush load` uses the option names of oha for the test, and the syntax of HTTPie for the request.

```sh
bloodrush load -z 30s -c 100 -q 500 --latency-correction :8080/users
```

## The same

- `-n`, `-c`, `-z`, `-q` and `-t`, with the same defaults
- `--latency-correction`, `--disable-keepalive`, `--connect-timeout` and `--worker-threads`
- `--output-format` with `text`, `json`, `csv` and `quiet`, and `-o`
- `--no-tui`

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
- `load` must be the first argument.
- By default, Bloodrush uses at most 3 threads, or 6 for `https://`. oha uses one for each physical core.

## Not available

- `-p`, several requests at a time on one HTTP/2 connection
- `-w`, waiting for running requests at the end of `-z`
- `--burst-delay` and `--burst-rate`
- `--rand-regex-url`, `--urls-from-file` and `-Z`
- `--redirect`: redirects are counted, not followed
- `--insecure`: certificates are always verified. `--verify=PATH` replaces `--cacert`, and trusts only that file.
- `--connect-to`, `--ipv4`, `--ipv6` and `--no-pre-lookup`
- `--stats-success-breakdown`, `--db-url` and `--time-unit`
- HTTP/2, HTTP/3, unix sockets and TLS 1.2 under load. [A single request](https) supports HTTP/2 and unix sockets.
- Client certificates and AWS signatures

An option that is not available is refused with a message, never ignored.
