title: Headers and cookies
lead: Write a header as `Name:value` after the URL.

```sh
bloodrush :8080/users Accept-Language:fr X-Request-Id:42
```

```http
GET /users HTTP/1.1
Host: localhost:8080
User-Agent: bloodrush/0.2.0
Accept-Encoding: gzip, deflate
Accept: */*
Connection: keep-alive
Accept-Language: fr
X-Request-Id: 42
```

## Default headers

Bloodrush adds these headers itself:

| Header | Value |
|---|---|
| `Host` | Host and port of the URL |
| `User-Agent` | `bloodrush/` and the version |
| `Accept-Encoding` | `gzip, deflate`, or `identity` with `--download` |
| `Accept` | `*/*`, or `application/json, */*;q=0.5` with a JSON body or `--json` |
| `Connection` | `keep-alive` |
| `Content-Type` | With a body: `application/json`, or the type of the form or the file |
| `Content-Length` | With a body: its size in bytes. `0` for methods such as `POST` without a body. |

## Change, remove and empty

Write a header yourself to replace the default with the same name. You can also remove a default, or send a header without a value:

```sh
bloodrush :8080/users User-Agent:probe/1.0 Accept-Encoding: 'X-Trace;'
```

```http
GET /users HTTP/1.1
Host: localhost:8080
User-Agent: probe/1.0
Accept: */*
Connection: keep-alive
X-Trace:
```

| You write | Result |
|---|---|
| `User-Agent:probe/1.0` | Replaces the default |
| `Accept-Encoding:` | Removes the default |
| `X-Trace;` | Sends the header without a value. Quote it, because the shell ends a command at `;`. |

Write a header twice to send it twice. `Content-Length` cannot be set, it is always the size of the body.

## Cookies

Cookies are sent in the `Cookie` header. Quote it if it has more than one:

```sh
bloodrush :8080/account 'Cookie:session=k3x9; theme=dark'
```

To keep the cookies that a server sets and send them again, use a [session](sessions).

## Compressed responses

Bloodrush decodes responses with gzip, deflate, Brotli and Zstandard. You see the decoded body, whatever `Accept-Encoding` asked for. A body with any other `Content-Encoding` is printed as it arrived.
