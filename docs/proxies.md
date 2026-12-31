title: Proxies and unix sockets
lead: Send requests through an HTTP or SOCKS5 proxy, or to a server that listens on a socket file.

## HTTP proxy

`--proxy` takes the scheme of your request, a colon, and the address of the proxy:

```sh
bloodrush --proxy=http:http://localhost:3128 http://example.com
bloodrush --proxy=https:http://localhost:3128 https://example.com
```

To use one proxy for `http://` and `https://` requests, write `all:` before its address, or the address alone. The proxy itself is reached over plain HTTP; an `https://` address of a proxy is refused.

For HTTPS, Bloodrush opens a tunnel with `CONNECT`, so the proxy sees the host name and not the content.

## SOCKS5 proxy

Write `socks5://`, or `socks5h://` if the proxy should look up the host name. A user name and password in the address are sent to the proxy; percent-encode special characters.

```sh
bloodrush --proxy=all:socks5h://ada:secret@localhost:1080 https://example.com
```

## Load tests

`bloodrush load` takes the same proxies. For `https://` URLs, for `--http2` and for SOCKS5, each connection has a tunnel of its own, and the time to open it counts as time to connect. `--proxy-header` sends a header to an HTTP proxy:

```sh
bloodrush load -z 10s --proxy=https:http://localhost:3128 --proxy-header X-Team:core https://example.com
```

## Proxies from the environment

Without `--proxy`, Bloodrush uses the proxy in `http_proxy` or `https_proxy`, depending on the URL, or else the one in `all_proxy`. `no_proxy` is a list of exceptions separated by commas: a host also stands for its subdomains, an entry can have a port, and `*` turns proxies off. The names work in upper case too. With `--follow`, the proxy is chosen again for the address of each redirect.

```sh
no_proxy=localhost bloodrush http://localhost:8080/users
```

`--unix-socket` and `bloodrush load` ignore these variables.

## Unix sockets

`--unix-socket` connects to a socket file. The URL still supplies the path and the `Host` header. It cannot be combined with `--proxy`.

```sh
bloodrush --unix-socket=/var/run/docker.sock \
  http://localhost/v1.45/containers/json
```

## Timeouts

`--timeout` limits a request, and `--connect-timeout` only the time to open the connection, which defaults to 5 seconds. Both take seconds or a value with a unit, such as `500ms` or `2m`. `--timeout` has no default limit. A timeout exits with status 2.

```sh
bloodrush --timeout=2.5 :8080/slow
```
