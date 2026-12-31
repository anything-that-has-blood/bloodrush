title: Limits
lead: What a load test with Bloodrush does not do, and what limits its results.

## Machine limits

- Each connection needs a file descriptor. Raise the limit with `ulimit -n` before a test with more connections than it allows.
- With `--disable-keepalive`, closed connections occupy local ports for some time. A long test at a high rate can use up all of them.
- If Bloodrush uses all of its cores, it measures itself. Run it on another machine, or lower the rate.

## Protocols

- HTTP/3 is not supported.
- HTTPS uses TLS 1.3 only, as [HTTPS](https) describes. TLS in the client costs CPU time, so test the server without TLS if you want to know the throughput of the application.

## Requests

- Every request of a test is the same. URLs from a file, random URLs and bodies that change from line to line are not supported.
- Redirects are not followed.
- Digest authentication and sessions are for single requests.
