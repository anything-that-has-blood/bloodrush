title: Scripts and exit status
lead: Use a value from a response in a script, and let the script stop when a request fails.

```sh
TOKEN=$(bloodrush --select access_token POST :8080/login user=ada password=secret)
bloodrush --check-status -A bearer -a "$TOKEN" :8080/account
```

`--select` prints [one value](output#print-one-value) of a JSON response. `--check-status` turns an error response into an exit status.

## Exit status

Without `--check-status`, every response is a success, also `404` or `500`. With it, the status depends on the response:

```sh
if bloodrush --check-status --quiet :8080/health; then
  echo healthy
fi
```

| Status | Meaning |
|---|---|
| `0` | Bloodrush received a response |
| `1` | The request failed, or an argument is not valid |
| `2` | The request timed out |
| `3` | `3xx` response, with `--check-status` and without `--follow` |
| `4` | `4xx` response, with `--check-status` |
| `5` | `5xx` response, with `--check-status` |
| `6` | Too many redirects |

## The body in a pipe

In a pipe or a file, Bloodrush prints only the body, without colors or indentation:

```sh
bloodrush :8080/users | jq '.items[].name'
```

```text
"Ada"
"Grace"
```

Errors and warnings go to standard error, so they do not mix with the body. With `--check-status`, an error response also prints a warning, which `-qq` hides:

```text
bloodrush: warning: HTTP 404 Not Found
```

## Standard input

If standard input is not a terminal, Bloodrush reads it as the body of the request. In a cron job or a container, input may never arrive, and Bloodrush waits for it. Add `--ignore-stdin` there:

```sh
bloodrush --ignore-stdin POST :8080/jobs name=cleanup
```

## Load tests

`bloodrush load` exits with:

| Status | Meaning |
|---|---|
| `0` | At least one response arrived |
| `1` | No response arrived, or the test could not start |
| `130` | You stopped the test with Ctrl-C |

Error responses do not change this status. To fail a build when a server is too slow, write the limits into a [test](tests), or read the [JSON report](report-formats).
