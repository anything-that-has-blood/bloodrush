title: Rate and duration
lead: A load test ends after a number of requests or a duration. By default it sends as fast as the server responds, and `-q` limits the rate.

## Number of requests

`-n` defaults to 200. The requests are shared between the connections.

```sh
bloodrush load -n 5000 :8080/users
```

## Duration

`-z` takes a number with a unit, such as `500ms`, `30s` or `5m`, and cannot be combined with `-n`. Requests that are still running at the end are aborted and counted separately.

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

## Connections

`-c` defaults to 50. Connections are kept open and used again. `--disable-keepalive` opens a new one for each request, which measures the cost of connecting, and of the TLS handshake with HTTPS.

```sh
bloodrush load -c 20 --disable-keepalive :8080/users
```

## Timeouts

`-t` limits each request, and `--connect-timeout` the time to open a connection, which defaults to 5 seconds.

```sh
bloodrush load -z 30s -t 2s --connect-timeout 1s :8080/users
```
