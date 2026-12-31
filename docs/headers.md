title: Headers and cookies
lead: An item with a colon sets a header. Bloodrush adds the headers that a request needs, and each default can be replaced or removed.

```sh
bloodrush :8080/users Accept-Language:fr X-Request-Id:42
```

## Default headers

| Header | Value | Sent |
|---|---|---|
| `Host` | Host and port of the URL | Always |
| `User-Agent` | `bloodrush/` and the version | Always |
| `Accept` | `*/*`, or `application/json, */*;q=0.5` with a JSON body or `--json` | Always |
| `Accept-Encoding` | `gzip, deflate`, or `identity` with `--download` | Always |
| `Connection` | `keep-alive` | Always |
| `Content-Type` | `application/json`, or the type of the form or the file | With a body |
| `Content-Length` | Size of the body in bytes | With a body, and as `0` for methods such as `POST` without one |

Responses with gzip, deflate, Brotli or Zstandard encoding are decoded, whatever `Accept-Encoding` asks for.

## Replace, remove and empty

A header item replaces the default with the same name. A name with only a colon removes the default, and a name followed by a semicolon sends the header with an empty value.

```sh
bloodrush :8080/users User-Agent:probe/1.0
bloodrush :8080/users Accept-Encoding:
bloodrush :8080/users 'X-Trace;'
```

Repeat an item to send the header more than once. `Content-Length` is always the size of the body and cannot be set.

## Cookies

Set the `Cookie` header. Quote it if it has more than one cookie.

```sh
bloodrush :8080/account 'Cookie:session=k3x9; theme=dark'
```

To store the cookies that a server sets and send them again, use a [session](sessions).
