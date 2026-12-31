title: JSON and CSV output
lead: `--output-format` prints the report as JSON, or one line of CSV for each request.

## JSON

```sh
bloodrush load --output-format json -n 1000 :8080/users
```

```json
{
  "summary": {
    "successRate": 1.000000,
    "total": 0.069850708,
    "slowest": 0.008050000,
    "fastest": 0.000062500,
    "average": 0.001388603,
    "requestsPerSec": 14316.247160,
    "totalData": 85000,
    "sizePerRequest": 85,
    "sizePerSec": 1216881.008565
  },
```

The parts `responseTimeHistogram`, `latencyPercentiles`, `details`, `statusCodeDistribution` and `errorDistribution` follow. The names of the fields and their structure follow those of oha, so that scripts for its JSON output can be used. Times are in seconds and sizes in bytes. A value that does not exist, such as a latency without any response, is `null`.

## Successful responses

A server often refuses a request faster than it answers one, which makes the latencies look better than they are. `--stats-success-breakdown` adds them separately:

```sh
bloodrush load --output-format json --stats-success-breakdown -n 1000 :8080/users
```

| Field | Responses |
|---|---|
| `responseTimeHistogramSuccessful`, `latencyPercentilesSuccessful` | Status `200` to `299` |
| `responseTimeHistogramNotSuccessful`, `latencyPercentilesNotSuccessful` | Every other status |

## Check a threshold

This fails if one request in a hundred takes longer than 100 ms:

```sh
bloodrush load --output-format json -n 5000 -q 200 \
  --latency-correction :8080/users > report.json
jq -e '.latencyPercentiles.p99 < 0.1' report.json
```

You can also save the request and its limits in a file, and check them with [`bloodrush test`](tests#limits-for-a-load-test).

## CSV

`csv` prints a header and one line for each request while the test runs. The columns are `request-start`, `DNS`, `DNS+dialup`, `Response-delay`, `request-duration`, `bytes`, `status` and `error`, with times in seconds.

```sh
bloodrush load --output-format csv -n 1000 :8080/users > requests.csv
```

```text
request-start,DNS,DNS+dialup,Response-delay,request-duration,bytes,status,error
0.000034666,0.002302417,0.000228000,0.000479167,0.000479167,85,200,
0.000513833,0.000000000,0.000000000,0.000198208,0.000198208,85,200,
0.000712041,0.000000000,0.000000000,0.000306709,0.000306709,85,200,
```

## Write to a file

`-o` writes the report to a file instead of standard output:

```sh
bloodrush load -o report.json --output-format json :8080/users
```

`--output-format quiet` prints no report. Errors are still shown.
