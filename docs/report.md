title: Reading the report
lead: The text report has a summary, a histogram and percentiles of the latency, connection times, and the number of responses for each status code.

```text
Summary:
  Success rate:  100.00%
  Total:         4.9997 s
  Slowest:       10.5626 ms
  Fastest:       0.0755 ms
  Average:       0.7240 ms
  Requests/sec:  1000.0637

  Total data:    415.04 KiB
  Size/request:  85 B
  Size/sec:      83.01 KiB

Response time histogram:
   0.0755 ms [1]    |
   1.1242 ms [4883] |■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
   2.1729 ms [57]   |
   3.2216 ms [17]   |
   4.2703 ms [12]   |
   5.3191 ms [13]   |
   6.3678 ms [7]    |
   7.4165 ms [5]    |
   8.4652 ms [4]    |
   9.5139 ms [0]    |
  10.5626 ms [1]    |

Response time distribution:
  10.00% in 0.6492 ms
  25.00% in 0.6656 ms
  50.00% in 0.6738 ms
  75.00% in 0.6779 ms
  90.00% in 0.6984 ms
  95.00% in 0.7598 ms
  99.00% in 2.8590 ms
  99.90% in 7.3892 ms
  99.99% in 10.5626 ms

Details (average, fastest, slowest):
  Connect:       0.1434 ms, 0.0669 ms, 0.3714 ms
  First byte:    0.7240 ms, 0.0755 ms, 10.5626 ms
  DNS lookup:    1.3000 ms

Status code distribution:
  [200] 5000 responses

```

This report is from `bloodrush load -n 5000 -q 1000 --latency-correction :8080/users` against a server on the same machine.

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
