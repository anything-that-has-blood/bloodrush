title: Scripting and exit status
lead: Bloodrush exits with 0 when it got a response, whatever its status code. `--check-status` turns error responses into exit statuses.

```sh
if bloodrush --check-status --quiet :8080/health; then
  echo healthy
fi
```

## Exit status

| Status | Meaning |
|---|---|
| `0` | A response was received |
| `1` | The request failed, or an argument is not valid |
| `2` | The request timed out |
| `3` | `3xx` response, with `--check-status` and without `--follow` |
| `4` | `4xx` response, with `--check-status` |
| `5` | `5xx` response, with `--check-status` |
| `6` | Too many redirects |

## Standard input

If standard input is not a terminal, Bloodrush reads it as the body of the request. In a cron job, a container or a loop, nothing may ever arrive there. Add `--ignore-stdin` in scripts, so that the program does not wait for it. Empty input counts as no body.

```sh
bloodrush --ignore-stdin POST :8080/jobs name=cleanup
```

## Use the body

When the output is redirected, only the body is printed, without colors or formatting. It can go directly into another program:

```sh
bloodrush :8080/users | jq '.[].name'
```

Errors go to standard error and do not mix with the body. With `--check-status`, so does a warning with the status, such as `HTTP 404 Not Found`; `-qq` hides it.

## Load tests in CI

`bloodrush load` has a [JSON report](report-formats) for thresholds in a pipeline. It exits with:

| Status | Meaning |
|---|---|
| `0` | At least one response was completed |
| `1` | No response was completed, or the test could not start |
| `130` | The test was stopped with Ctrl-C |

Error responses do not change the exit status. Read them from the report.
