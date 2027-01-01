title: Options
lead: Every option of `bloodrush`. The options of `bloodrush load` are on [their own page](load-options).

```text
bloodrush [OPTIONS] [METHOD] URL [HEADER|PARAMETER|FIELD|FILE...]
```

Options can stand anywhere before `--`. A long option takes its value after `=` or as the next argument. Short options can be written together, such as `-fv`. `--no-` in front of a long name restores its default.

## Arguments

| Argument | Meaning |
|---|---|
| `METHOD` | The [HTTP method](methods). Defaults to `GET`, or to `POST` if the request has a body. |
| `URL` | The address. The scheme defaults to `http://`, and `:8080/path` means `localhost`. |
| `Name:value` | A header |
| `name==value` | A URL parameter |
| `name=value`, `name:=json` | A field with a string, or with any JSON value |
| `name@path` | A file to upload, with `--form` or `--multipart` |
| `@path` | A file as the whole body. `@-` is [standard input](scripting#standard-input). |

[Headers, parameters and data](request-data) has examples of each.

## Body

| Option | Meaning |
|---|---|
| `--json`, `-j` | Sends fields as JSON, the default, and asks for a JSON response |
| `--form`, `-f` | Sends fields as a form, or as multipart if there is a file |
| `--multipart` | Sends fields as `multipart/form-data` |
| `--boundary=TEXT` | Sets the multipart boundary |
| `--raw=TEXT` | Sends the text as the body |
| `--compress`, `-x` | Compresses the body with deflate; twice to do so even if it gets larger |
| `--chunked` | Sends the body with chunked transfer encoding |

## Output

| Option | Meaning |
|---|---|
| `--print=PARTS`, `-p` | Prints the parts `H`, `B`, `h`, `b` and `m` |
| `--headers`, `-h` | Prints only the response headers |
| `--body`, `-b` | Prints only the response body |
| `--meta`, `-m` | Prints only the metadata of the response |
| `--verbose`, `-v` | Same as `--all --print=HBhb`; twice for the metadata too |
| `--all` | Prints every response of a redirect chain |
| `--history-print=WHAT`, `-P` | The parts that `--all` prints of the requests and responses before the last one. Defaults to those of `--print`. |
| `--style=THEME`, `-s` | [Colors](output#colors): `auto`, `monokai`, `solarized`, `dracula` or `gruvbox` |
| `--select=PATH` | Prints only the value at a [path](output#print-one-value) of the JSON response |
| `--pretty=WHAT` | `all`, `colors`, `format` or `none` |
| `--sorted`, `--unsorted` | Sorts headers and JSON keys, or keeps their order, the default |
| `--format-options=LIST` | Sets [how text is formatted](output#sort-and-indent) |
| `--response-mime=TYPE` | Formats the body as this type |
| `--response-charset=NAME` | A [charset](output#charsets) such as `latin1` or `windows-1251`, instead of what the response says |
| `--stream`, `-S` | Prints the body while it arrives |
| `--output=PATH`, `-o` | Writes the output to a file |
| `--download`, `-d` | Saves the body to a file |
| `--continue`, `-c` | Resumes a download |
| `--quiet`, `-q` | Prints only errors and warnings; twice for errors only |

## Connection

| Option | Meaning |
|---|---|
| `--timeout=TIME` | Limits the request. No limit by default. |
| `--connect-timeout=TIME` | Limits the time to connect. Defaults to `5s`. |
| `--proxy=SCHEME:URL` | Uses an `http://`, `socks5://` or `socks5h://` proxy for `http`, `https` or `all` URLs |
| `--unix-socket=PATH` | Connects to a unix socket |
| `--http2` | Offers HTTP/2 over HTTPS, and uses it directly over plain HTTP |
| `--verify=VALUE` | `yes`, the default, or the path of a CA file that replaces the authorities of the system. `no` is an error for HTTPS. |
| `--insecure` | Same as `--verify=no`: [an error for HTTPS](https#use-another-certificate-authority) |
| `--max-headers=N` | Fails if a response has more headers. No limit by default. |
| `--default-scheme=SCHEME` | The scheme for URLs without one. Defaults to `http`. |
| `--path-as-is` | Sends `..` and `.` in the path unchanged |

## Authentication and sessions

| Option | Meaning |
|---|---|
| `--auth=USER[:PASSWORD]`, `-a` | The credentials, or the token with `bearer`. Asks for a missing password in a terminal. |
| `--auth-type=TYPE`, `-A` | `basic`, `digest`, `bearer` or `aws` |
| `--aws-sigv4=aws:amz:REGION:SERVICE` | Signs for [AWS](authentication#aws-signatures). Only needed if the host name does not contain the region and the service. |
| `--aws-session=TOKEN` | The session token of temporary AWS credentials |
| `--ignore-netrc` | Takes no credentials from [`.netrc`](authentication#passwords-from-netrc) |
| `--session=NAME` | Uses and updates a session |
| `--session-read-only=NAME` | Uses a session without updating it |

## Redirects and status

| Option | Meaning |
|---|---|
| `--follow`, `-F` | Follows redirects |
| `--max-redirects=N` | Limits the redirects. Defaults to `30`. |
| `--check-status` | Exits with 3, 4 or 5 for a `3xx`, `4xx` or `5xx` response |

## Other

| Option | Meaning |
|---|---|
| `--offline` | Prints the request without sending it |
| `--curl` | Prints a [curl command](curl#print-a-curl-command) for the request, with its credentials, without sending it |
| `--ignore-stdin`, `-I` | Does not read [standard input](scripting#standard-input), which is otherwise the body if it is piped and nothing else gives one |
| `--help` | Prints the options. `bloodrush help` does the same, and `bloodrush help load` prints those of `load`. |
| `--version` | Prints the version |

## Other commands

| Command | Meaning |
|---|---|
| `bloodrush load` | Repeats a request as a [load test](first-load-test) |
| `bloodrush curl` | Turns a [curl command](curl) into a Bloodrush command |
| `bloodrush run NAME` | Sends a [saved request](saved-requests) |
| `bloodrush test` | [Checks](tests) the responses of saved requests |
| `bloodrush vault` | Stores [secrets](secrets) |

[bloodrush.toml](project-file) lists the options of `run`, `test` and `vault`.

## Times

A time is a number of seconds, such as `2.5`, or numbers with the units `ns`, `us`, `ms`, `s`, `m` and `h`, such as `500ms` or `1m30s`.
