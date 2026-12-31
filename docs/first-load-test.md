title: First load test
lead: `bloodrush load` repeats one request over many connections and reports throughput and latency.

> Run load tests only against servers that you operate or have permission to test.

## Prepare the request

A load test takes the same method, URL, [headers and data](request-data) as a single request. Send it once first and check the response:

```sh
bloodrush POST :8080/users name=Ada age:=36
```

## Repeat it

Add `load`. Without options, Bloodrush sends 200 requests over 50 connections. If the server cannot be reached, the test ends at once with an error instead of a report.

```sh
bloodrush load POST :8080/users name=Ada age:=36
```

The report begins with a summary and the latency, and ends with the status codes. This one is shortened:

```text
Summary:
  Success rate:  100.00%
  Total:         9.7063 ms
  Slowest:       4.1978 ms
  Fastest:       1.4618 ms
  Average:       2.2132 ms
  Requests/sec:  20605.1931

Response time distribution:
  50.00% in 1.7326 ms
  90.00% in 3.9240 ms
  99.00% in 4.1861 ms

Status code distribution:
  [201] 200 responses
```

## Set the size

`-n` is the total number of requests, and `-c` the number of connections. Each connection sends its next request as soon as it has the response to the previous one.

```sh
bloodrush load -n 10000 -c 100 :8080/users
```

`-n` accepts `k` for thousand and `m` for million, such as `10k`.

## Run for a time

A fixed duration is easier to compare between runs than a fixed number, because a faster server does not make the test shorter:

```sh
bloodrush load -z 30s -c 100 :8080/users
```

While it runs, the terminal shows the rate, the response times and the status codes. Press `q` to stop early:

<img class="live" src="/live.svg" width="868" height="532" alt="The live view of a load test, with panels for the progress, figures, status codes and two charts">

## Read the result

Look at the success rate and the status codes first. Latency has no meaning when the responses are errors. [Reading the report](report) explains each value.

## Get comparable numbers

- Run the server and Bloodrush on different machines, or accept that they compete for the same cores.
- Warm the server up with a short run, and do not use its numbers.
- Repeat each run a few times, and compare the spread as well as the average.
- Change one thing between two runs.
- Set a [rate](rate) when you measure latency. Without one, the test measures the server at its limit.
