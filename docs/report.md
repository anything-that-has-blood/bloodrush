title: Reading the report
lead: The text report has a summary, a histogram and percentiles of the latency, connection times, and the number of responses for each status code.

```text
Summary:
  Success rate:  100.00%
  Total:         4.9991 s
  Slowest:       19.5782 ms
  Fastest:       0.0465 ms
  Average:       0.4169 ms
  Requests/sec:  1000.1744

  Total data:    146.48 KiB
  Size/request:  30 B
  Size/sec:      29.30 KiB

Response time histogram:
   0.0465 ms [1]    |
   1.9996 ms [4726] |■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
   3.9528 ms [90]   |
   5.9060 ms [97]   |
   7.8591 ms [42]   |
   9.8123 ms [21]   |
  11.7655 ms [8]    |
  13.7187 ms [5]    |
  15.6718 ms [4]    |
  17.6250 ms [3]    |
  19.5782 ms [3]    |

Response time distribution:
  10.00% in 0.0593 ms
  25.00% in 0.0745 ms
  50.00% in 0.0909 ms
  75.00% in 0.1006 ms
  90.00% in 0.2063 ms
  95.00% in 2.5477 ms
  99.00% in 7.3564 ms
  99.90% in 16.0236 ms
  99.99% in 19.5782 ms

Details (average, fastest, slowest):
  Connect:       0.1941 ms, 0.0938 ms, 0.8890 ms
  First byte:    0.4169 ms, 0.0465 ms, 19.5782 ms
  DNS lookup:    1.5542 ms

Status code distribution:
  [201] 5000 responses
```

This report is from `bloodrush load -n 5000 -q 1000 --latency-correction POST :8080/users name=Ada age:=36` against a server on the same machine.

## While the test runs

In a terminal, Bloodrush shows the current rate, latency, responses and errors on standard error. In a terminal of at least 64 columns and 20 rows, two charts show the responses of each second and how the response times are spread. The last column is the current second, which is not over yet. `--no-tui` turns this off. The report itself is printed at the end.

Press Ctrl-C to stop early. The report then covers the requests that were completed, and says that the run was stopped.

## Summary

| Value | Meaning |
|---|---|
| Success rate | Share of finished requests that got a complete response, whatever its status code |
| Total | Duration of the test |
| Slowest, Fastest, Average | Latency of single requests, from sending to the last byte |
| Requests/sec | Responses divided by the duration. Requests without a complete response do not count. |
| Total data | Bytes of all response bodies |
| Size/request | Average body size |
| Size/sec | Body bytes per second |

## Response time histogram

Each row has an upper bound, the number of requests between it and the row before, and a bar. Two separate peaks often mean two kinds of responses, such as hits and misses of a cache.

## Response time distribution

A percentile is the latency that this share of the requests did not exceed: with `99.00% in 40.0000 ms`, one request in a hundred took longer than 40 ms. Prefer percentiles to the average, which hides slow requests. Percentiles are accurate to 0.4%, while the fastest, slowest and average latencies are exact. A high percentile needs enough requests: `99.90%` of 200 requests is the slowest one, and shows the value of `Slowest`.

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
