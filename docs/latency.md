title: Latency and coordinated omission
lead: A load generator that waits for a slow server sends fewer requests exactly when latency is high. `--latency-correction` counts the time that those requests would have waited.

```sh
bloodrush load -z 1m -q 200 --latency-correction :8080/users
```

## The problem

Suppose one connection should send 10 requests per second, and the server normally responds within 5 ms. Then it stalls for one second. The request that is running takes one second. The nine that were due during the stall are not sent, because the connection is busy. They are sent afterwards, and each takes 5 ms.

Measured from the moment of sending, the test has one slow request. Users who arrived during the stall would have waited as well: 900 ms, 800 ms, and so on. The load generator and the server have coordinated, and the report omits most of the stall.

## The correction

With `-q`, each request has a time at which it is due. `--latency-correction` measures from that time instead of from the time of sending, so the wait for a free connection is part of the latency.

| Measured from | Answers |
|---|---|
| Sending, the default | How long does the server need for a request? |
| The due time, with `--latency-correction` | How long does a client wait that arrives at this rate? |

The option has an effect only with a rate. Without one, no request is due at a certain time.

## Choose a rate

Percentiles are only comparable at the same rate. Find the maximum throughput with a run without `-q`, then measure latency at a rate that your service has to sustain, well below that maximum. Near the maximum, queues grow for as long as the test runs, and corrected latency grows with them.
