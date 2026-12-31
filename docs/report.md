title: Reading the report
lead: The text report has a summary, the distribution of latency, and the number of responses for each status code.

## While the test runs

In a terminal, Bloodrush shows the progress on standard error. `--no-tui` turns this off. The report itself is printed at the end.

Press Ctrl-C to stop early. The report then covers the requests that were completed.

## Summary

| Value | Meaning |
|---|---|
| Success rate | Requests that got a response, whatever its status code |
| Total | Duration of the test |
| Slowest, fastest, average | Latency of single requests, from sending to the last byte |
| Requests/sec | Completed requests divided by the duration |
| Total data | Bytes of all response bodies |
| Size/request | Average body size |
| Size/sec | Body bytes per second |

## Histogram

The histogram groups the requests by latency. Two separate peaks often mean two kinds of responses, such as hits and misses of a cache.

## Latency distribution

A percentile is the latency that this share of the requests did not exceed: with a `99.00%` of 40 ms, one request in a hundred took longer than 40 ms. Prefer percentiles to the average, which hides slow requests. Percentiles are accurate to 0.4%, while the fastest, slowest and average latencies are exact. A high percentile needs enough requests: `99.90%` of 200 requests is the slowest one.

## Connection times

The host name is looked up once, before the test. Connect times are those of opening connections, and include the TLS handshake for HTTPS. With connections that are used again, they occur once per connection and not once per request.

## Status codes and errors

Status codes are counted for all responses. Errors are requests without a response, such as refused connections and timeouts, and they are grouped by their message.
