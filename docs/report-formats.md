title: JSON and CSV output
lead: `--output-format` prints the report as JSON, or one line of CSV for each request.

## JSON

```sh
bloodrush load --output-format json -n 1000 :8080/users
```

The names of the fields and their structure follow those of oha, so that scripts for its JSON output can be used. Times are in seconds and sizes in bytes. A value that does not exist, such as a latency without any response, is `null`.

## Check a threshold

A pipeline can read the report with `jq` and fail if a limit is exceeded:

```sh
bloodrush load --output-format json -n 5000 -q 200 \
  --latency-correction :8080/users > report.json
jq -e '.latencyPercentiles.p99 < 0.1' report.json
```

## CSV

`csv` prints a header and one line for each request while the test runs. The columns are `request-start`, `DNS`, `DNS+dialup`, `Response-delay`, `request-duration`, `bytes`, `status` and `error`, with times in seconds.

```sh
bloodrush load --output-format csv -n 1000 :8080/users > requests.csv
```

## Write to a file

`-o` writes the report to a file instead of standard output:

```sh
bloodrush load -o report.json --output-format json :8080/users
```

`--output-format quiet` prints no report. Errors are still shown.
