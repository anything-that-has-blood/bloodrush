title: Load options
lead: Every option of `bloodrush load`. The method, the URL, headers and data are the same as for a single request.

```text
bloodrush load [OPTIONS] [METHOD] URL [HEADER|PARAMETER|FIELD|FILE...]
```

## Load

| Option | Meaning |
|---|---|
| `-n N` | Number of requests. Defaults to `200`. Accepts `k` and `m`, such as `10k`. |
| `-z TIME` | Runs for a time. Cannot be combined with `-n`. |
| `-c N` | Number of connections. Defaults to `50`. |
| `-q N` | Requests per second for the whole test. No limit by default. |
| `--burst-delay=TIME` | Sends requests in [bursts](rate#bursts), with this time from one to the next |
| `--burst-rate=N` | Requests in each burst. Defaults to `1`. |
| `-w`, `--wait-ongoing-requests-after-deadline` | With `-z`, lets running requests finish |
| `--http2` | Uses HTTP/2 |
| `-p N` | With `--http2`, requests at the same time on each connection. Defaults to `1`. |
| `--latency-correction` | Measures from the time a request was due. Needs `-q`. |
| `--disable-keepalive` | Opens a new connection for each request |
| `--worker-threads=N` | Number of threads. By default one for every 4 connections, at most `3` for `http://` and `6` for `https://` and HTTP/2. |

## Report

| Option | Meaning |
|---|---|
| `--output-format=FORMAT` | `text`, `json`, `csv` or `quiet` |
| `--output=PATH`, `-o` | Writes the report to a file |
| `--stats-success-breakdown` | Adds the latencies of [successful and other responses](report-formats#successful-responses) to the JSON report |
| `--no-tui` | Turns off the [live view](report#while-the-test-runs) |
| `--fps=N` | How often the live view is drawn per second. Defaults to `10`. |
| `--no-color` | Uses no colors |
| `--time-unit=UNIT`, `-u` | `ns`, `us`, `ms`, `s`, `m` or `h`, for the text report. JSON and CSV always use seconds. |

## Connection

| Option | Meaning |
|---|---|
| `--timeout=TIME`, `-t` | Limits each request. No limit by default. |
| `--connect-timeout=TIME` | Limits the time to connect. Defaults to `5s`. |
| `--proxy=SCHEME:URL` | Uses an `http://`, `socks5://` or `socks5h://` [proxy](proxies) for `http`, `https` or `all` URLs |
| `--proxy-header=NAME:VALUE` | Sends a header to an `http://` proxy. Can be repeated. |
| `--unix-socket=PATH` | Connects to a unix socket |
| `--connect-to=HOST:PORT:TO_HOST:TO_PORT` | Connects to another address than that of the URL. The `Host` header and the certificate check stay those of the URL. An empty `HOST` or `PORT` matches any. |
| `--ipv4`, `--ipv6` | Uses only addresses of this kind |
| `--verify=PATH` | Trusts the certificates in a PEM file instead of those of the system |
| `--default-scheme=SCHEME` | The scheme for URLs without one. Defaults to `http`. |
| `--path-as-is` | Sends `..` and `.` in the path unchanged |

`--insecure` and `--verify=no` are refused for `https://` URLs. [Limits](load-limits) has the details.

## Request

| Option | Meaning |
|---|---|
| `--json`, `-j` | Sends fields as JSON, the default |
| `--form`, `-f` | Sends fields as a form, or as multipart if there is a file |
| `--multipart` | Sends fields as `multipart/form-data` |
| `--boundary=TEXT` | Sets the multipart boundary |
| `--raw=TEXT` | Sends the text as the body |
| `-Z PATH` | Sends each line of a file as a body, [in turn](rate#different-requests) |
| `--urls-from-file` | The URL argument is a file with one URL per line |
| `--rand-regex-url` | The URL argument is a regular expression for [random URLs](rate#random-urls) |
| `--max-repeat=N` | The most repeats for `*`, `+` and `{n,}` in it. Defaults to `4`. |
| `--dump-urls=N` | Prints N of the random URLs and sends nothing |
| `--compress`, `-x` | Compresses the body with deflate; twice to do so even if it gets larger |
| `--chunked` | Sends the body with chunked transfer encoding |
| `--auth=USER[:PASSWORD]`, `-a` | The credentials, or the token with `bearer`. Asks for a missing password in a terminal. |
| `--auth-type=TYPE`, `-A` | `basic`, `digest`, `bearer` or `aws` |
| `--aws-sigv4=aws:amz:REGION:SERVICE` | Signs for [AWS](authentication#aws-signatures). Only needed if the host name does not contain the region and the service. |
| `--aws-session=TOKEN` | The session token of temporary AWS credentials |
| `--follow` | Follows [redirects](redirects#load-tests) on the same server |
| `--max-redirects=N` | The most redirects for each request. Defaults to `30`. |
| `--ignore-stdin`, `-I` | Does not read the body from standard input |

## Other

| Option | Meaning |
|---|---|
| `--help`, `-h` | Prints the options |
| `--version`, `-V` | Prints the version |

## Letters with another meaning

Some short options differ from those of a single request, because each command follows the tool that its users know.

| Option | `bloodrush` | `bloodrush load` |
|---|---|---|
| `-c` | `--continue` | Connections |
| `-q` | `--quiet` | Requests per second |
| `-h` | `--headers` | `--help` |
