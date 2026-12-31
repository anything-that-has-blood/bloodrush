title: Reading the report
lead: The text report has a summary, a histogram and percentiles of the latency, connection times, and the number of responses for each status code.

## While the test runs

In a terminal, Bloodrush shows the current rate, latency, responses and errors on standard error. `--no-tui` turns this off. The report itself is printed at the end.

Press Ctrl-C to stop early. The report then covers the requests that were completed, and says that the run was stopped.

## Summary

| Value | Meaning |
|---|---|
| Success rate | Share of finished requests that got a complete response, whatever its status code |
| Total | Duration of the test |
| Slowest, Fastest, Average | Latency of single requests, from sending to the last byte |
| Requests/sec | Completed requests divided by the duration |
| Total data | Bytes of all response bodies |
| Size/request | Average body size |
| Size/sec | Body bytes per second |

## Response time histogram

Each row has an upper bound, the number of requests between it and the row before, and a bar. Two separate peaks often mean two kinds of responses, such as hits and misses of a cache.

## Response time distribution

A percentile is the latency that this share of the requests did not exceed: with `99.00% in 40.0000 ms`, one request in a hundred took longer than 40 ms. Prefer percentiles to the average, which hides slow requests. Percentiles are accurate to 0.4%, while the fastest, slowest and average latencies are exact. A high percentile needs enough requests: `99.90%` of 200 requests is the slowest one.

## Details

Each line has the average, the fastest and the slowest value.

| Value | Meaning |
|---|---|
| Connect | Time to open a connection |
| First byte | Time from sending to the first byte of the response |
| DNS lookup | The one lookup before the test |

With connections that are used again, connect times occur once per connection and not once per request.

## Status codes and errors

Status codes are counted for all responses. The error distribution has the requests without a complete response, such as timeouts and closed connections. Requests that were still running when the time was up are listed as `aborted due to deadline` and do not lower the success rate.
