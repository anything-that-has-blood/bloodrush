title: Coming from HTTPie
lead: Bloodrush uses the grammar and option names of HTTPie CLI, so most commands work after `http` is replaced by `bloodrush`.

```sh
bloodrush PUT :8080/users/7 X-Team:core name=Ada age:=36
```

## The same

- Everything after the URL: headers, URL parameters, fields and files, with nested JSON and escaping
- `localhost` shortcuts such as `:8080/users`
- The default method, output and headers, except for `User-Agent`
- `--print`, `--pretty`, `--verbose`, `--download`, `--session`, `--check-status` and `--offline`
- The exit statuses

## Different

| HTTPie | Bloodrush |
|---|---|
| `http` and `https` | `bloodrush`, with `--default-scheme=https` for HTTPS |
| Sorts JSON keys and headers | Keeps the order of the server |
| Reads and prints JSON numbers again, so `1.10` becomes `1.1` | Keeps the text of numbers |
| `--style` selects a color theme | Uses the 16 colors of your terminal |
| `--verify=no` accepts any certificate | An error for HTTPS; use [`--verify=FILE`](https#self-signed-certificates) |
| `--ignore-netrc` | Not available; `.netrc` is [always read](authentication#passwords-from-netrc) |
| `--timeout` in seconds | Seconds, or a unit such as `500ms` |
| `--auth ada` asks for the password | `--auth ada` is an error; write `ada:PASSWORD` |
| Empty standard input is a body, so the method is `POST` | Empty standard input is no body |
| Standard input together with fields is an error | Standard input is [not read](scripting#standard-input) if there are fields |
| `--multipart` leaves out fields with `:=` | Sends them as text |
| TLS 1.2 and 1.3 | TLS 1.3 only |
| Configuration in `~/.config/httpie` | Configuration in `~/.config/bloodrush` |

Bloodrush does not read the configuration of HTTPie. Session files have the same layout and [can be used](sessions#sessions-of-httpie) if you give their path.

## Not available

- Plugins, and the authentication types that they add
- Client certificates, and the options `--ssl` and `--ciphers`
- `--style`, `--sorted`, `--unsorted` and `--format-options`
- `--response-charset` and `--response-mime`
- `--history-print`, `--max-headers`, `--debug` and `--traceback`

An option that is not available is refused with a message, never ignored.

## Added

- [`bloodrush load`](first-load-test) repeats a request as a load test
- [`bloodrush run`](saved-requests) and [`bloodrush test`](tests) for requests in a file, with a vault and tokens that refresh
- [`--curl`](curl) prints a request as a curl command, and `bloodrush curl` converts one
- [`--select`](output#print-one-value) prints one value of a JSON response
- `--unix-socket`, `--http2` and `--connect-timeout`
