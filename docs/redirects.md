title: Redirects
lead: Bloodrush prints a redirect and stops there. `--follow` goes on to the new address.

```sh
bloodrush :8080/old
```

```http
HTTP/1.1 301 Moved Permanently
Location: /users/7
Content-Length: 0
```

With `--follow`, or `-F`, you get the response of `/users/7`:

```sh
bloodrush --follow :8080/old
```

```http
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 30

{
    "id": 7,
    "name": "Ada",
    "age": 36
}
```

## Show each step

`--all` prints the redirects too, and not only the last response:

```sh
bloodrush --follow --all :8080/old
```

## Limit the number

Bloodrush follows at most 30 redirects. `--max-redirects` sets another limit. Above it, Bloodrush exits with status 6.

```sh
bloodrush --follow --max-redirects=5 :8080/old
```

## Method and body

| Status | The next request |
|---|---|
| `301`, `302` | `POST` becomes `GET` without a body. Other methods stay. |
| `303` | `GET` without a body. `HEAD` stays. |
| `307`, `308` | The same method and body |

## Credentials and cookies

If the redirect leads to another scheme, host or port, the next request has no credentials and none of your cookies. Cookies that a redirect sets are sent with the following requests, if they are valid for them.

A redirect from HTTPS to HTTP is not followed. Bloodrush prints a warning.

## Load tests

`bloodrush load` counts a redirect as a response. With `--follow` it goes on, and the latency covers all requests up to the last response:

```sh
bloodrush load --follow -n 1000 :8080/old
```

Only the last response is counted. A redirect to another scheme, host or port is not followed, because the connections of a test go to one server. It counts under its own status code, as does the redirect that exceeds `--max-redirects`. `--follow` cannot be combined with `--http2`.
