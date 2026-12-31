title: HTTP methods
lead: Write the method before the URL. Bloodrush supports the standard methods except `CONNECT`, and names of your own.

```sh
bloodrush DELETE :8080/users/7
```

```http
DELETE /users/7 HTTP/1.1
```

## Without a method

If you leave the method out, it is `GET`, or `POST` if the request has a body. These two commands send the same request:

```sh
bloodrush POST :8080/users name=Ada
bloodrush :8080/users name=Ada
```

Any method can have a body, also `GET` and `DELETE`.

## HEAD

`HEAD` asks for the headers of a response without its body:

```sh
bloodrush HEAD :8080/users/7
```

```http
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 30
```

To see only the headers of a `GET` request, use [`--headers`](output) instead.

## OPTIONS

`OPTIONS` asks which methods an address supports. The server answers in the `Allow` header:

```sh
bloodrush OPTIONS :8080/users/7
```

```http
HTTP/1.1 204 No Content
Allow: GET, HEAD, PUT, PATCH, DELETE, OPTIONS
```

To test a CORS preflight, add the headers that a browser sends:

```sh
bloodrush OPTIONS :8080/users \
  Origin:https://app.example.com \
  Access-Control-Request-Method:POST
```

## QUERY

`QUERY` is a search with a body. Like `GET`, it changes nothing on the server.

```sh
bloodrush QUERY :8080/users name=Ada
```

```http
QUERY /users HTTP/1.1
Content-Type: application/json
Content-Length: 14

{
    "name": "Ada"
}
```

## Other methods

Bloodrush sends any other name as well, whether it is a registered method or your own. WebDAV has `PROPFIND`, UPnP has `M-SEARCH`, and many caches accept `PURGE`:

```sh
bloodrush PROPFIND :8080/files Depth:1 @query.xml
bloodrush PURGE :8080/users/7
bloodrush M-SEARCH :8080/devices ST:ssdp:all
```

Bloodrush sends `M-SEARCH` over TCP. The discovery of UPnP devices uses UDP, which Bloodrush does not support.

A name with only letters can be typed in lower case: `purge` is sent as `PURGE`. A name with a hyphen, an underscore or a digit must be typed in upper case, because it could also be a host name.

`CONNECT` is refused. It opens a tunnel through a proxy, which [`--proxy`](proxies) does for you. `OPTIONS *`, for the whole server instead of one address, is not supported.
