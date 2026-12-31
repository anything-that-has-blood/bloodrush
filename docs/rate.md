title: Rate and duration
lead: A load test ends after a number of requests or a duration. By default it sends as fast as the server responds, and `-q` limits the rate.

## Number of requests

`-n` defaults to 200. The requests are shared between the connections.

```sh
bloodrush load -n 5000 :8080/users
```

## Duration

`-z` takes a number with a unit, such as `500ms`, `30s` or `5m`, and cannot be combined with `-n`. Requests that are still running at the end are aborted and counted separately. `-w` lets them finish, and `-t` limits how long that takes.

```sh
bloodrush load -z 2m :8080/users
```

## Rate

`-q` sets the number of requests per second for the whole test, not for each connection.

```sh
bloodrush load -z 1m -c 50 -q 500 :8080/users
```

The rate is reached only if there are enough connections. With a latency of 100 ms, one connection sends at most 10 requests per second, so 500 per second need at least 50. If the achieved rate in the report is lower than the rate you asked for, raise `-c`, or the server is at its limit.

With a rate, turn on [latency correction](latency).

## Bursts

`--burst-delay` sends requests in bursts instead of evenly. This starts 20 requests every 2 seconds:

```sh
bloodrush load -n 200 -c 20 --burst-delay 2s --burst-rate 20 :8080/users
```

A burst starts at once only if there are as many connections as requests in it. It cannot be combined with `-q`.

## Connections

`-c` defaults to 50. Connections are kept open and used again. `--disable-keepalive` opens a new one for each request, which adds the cost of connecting to the measurement.

```sh
bloodrush load -c 20 --disable-keepalive :8080/users
```

## HTTP/2

With `--http2`, `-p` sets how many requests run at the same time on each connection. This runs 200 at a time over 10 connections:

```sh
bloodrush load -z 30s -c 10 -p 20 --http2 https://api.example.com/users
```

If the server allows fewer requests on a connection, the others wait. `http://` URLs use HTTP/2 directly, without an upgrade.

## Different requests

`--urls-from-file` reads one URL per line from the file that stands in place of the URL. `-Z` reads one body per line:

```sh
bloodrush load -n 1000 --urls-from-file urls.txt
bloodrush load -n 1000 -Z users.jsonl POST :8080/users
```

The lines take turns, so with `-n` equal to the number of lines each is sent once. Empty lines are left out. Headers, parameters and other options apply to all of them. The URLs must have the same scheme, host and port.

## Timeouts

`-t` limits each request, and `--connect-timeout` the time to open a connection, which defaults to 5 seconds.

```sh
bloodrush load -z 30s -t 2s --connect-timeout 1s :8080/users
```
