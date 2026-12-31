title: Tests
lead: Write down what a response must look like, and check all requests with `bloodrush test`.

Add a table `expect` to a request in `bloodrush.toml`:

```toml
[vars]
host = "http://localhost:8080"

[request.user]
send = "{{host}}/users/7"

[request.user.expect]
status = 200
time = "500ms"
headers.content-type = "application/json"
body.name = "Ada"
```

```sh
bloodrush test
```

```text
ok    user  200  1.9 ms

1 passed, 0 failed
```

`bloodrush test` sends each request that has an `expect` or [`capture`](captures) table, in the order of the file, and prints one line for it. Give names to run only some of them, in the order that you write.

```sh
bloodrush test user create-user
```

## What you can check

| Key | The test passes if |
|---|---|
| `status` | the status code is this one, or one of a list such as `[200, 204]` |
| `time` | the whole response arrived within this time, such as `"500ms"` |
| `headers.NAME` | the header contains this text |
| `body."PATH"` | the value at this path is equal |
| `within` | all of the above is true [within this time](tests#wait-for-a-server-that-starts). The request is repeated until then. |

The path is the same as for [`--select`](output#print-one-value). Quote it if it has a dot or brackets. The value has the types of TOML, so `36` is not the same as `"36"`. With `[]` in the path, the values are compared as a list:

```toml
[request.users.expect]
body.total = 2
body."items[0].name" = "Ada"
body."items[].id" = [7, 8]
```

Numbers are equal if their value is, so `36` matches `36.0`. The order of the keys in an object does not matter.

## When a test fails

All tests run, also after a failure. The reasons are below the name. Here `user` expects the wrong status and the wrong name:

```text
FAIL  user         200  1.3 ms
      status is 200, expected 201
      body name is "Ada", expected "Grace"
ok    users        200  0.3 ms
ok    create-user  201  0.2 ms

2 passed, 1 failed
```

The exit status is 1 if a test failed, and 0 if all passed.

A server that never answers does not block the run: `bloodrush test` gives up after 30 seconds. For another limit, add [`--timeout`](proxies#timeouts) to the request in `send`.

## Wait for a server that starts

`within` repeats a request until its expectations hold:

```toml
[request.health]
send = "{{host}}/health"

[request.health.expect]
status = 200
within = "30s"
```

Bloodrush waits 250 ms after each attempt and tries again, also if the server refuses the connection. If the time is over, the test fails and shows the last reason:

```text
FAIL  health
      cannot connect to 127.0.0.1:8080: Connection refused; check the port and that the server is running
      tried for 29.78 s

0 passed, 1 failed
```

Put this request first in the file, so that the others run when the server is ready. `within` alone in the table waits for any response, whatever its status. It is for requests only, not for load tests.

> `within` sends the same request again and again, also a `POST`, and also while a value of its [`capture`](captures) table is missing. Use it for requests that may arrive several times.

## Limits for a load test

A load test can fail if the server is too slow:

```toml
[load.users-load]
request = "user"
options = "-n 5000 -c 50"

[load.users-load.expect]
success = 100
rate = 1000
p95 = "20ms"
p99 = "50ms"
```

| Key | The test passes if |
|---|---|
| `success` | at least this percentage of the requests got a status from 200 to 399 |
| `rate` | there were at least this many requests per second |
| `p50`, `p95`, `p99` or any other percentile | this share of the requests took at most this time |

`success` differs from the success rate in the [report](report), which counts every response, also `500`. Quote a percentile that has a dot: `"p99.9" = "80ms"`.

Load tests run only if you name them. `bloodrush test --load` runs them all, together with the requests.

```sh
bloodrush test users-load
```

The line has the achieved rate and the duration:

```text
ok    users-load  130453 requests/s  38 ms

1 passed, 0 failed
```

## GitHub Actions

This job starts a server and tests it on each push. The password comes from the secrets of the repository.

```yaml
name: API tests
on: push
jobs:
  api:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Install Bloodrush
        run: |
          curl -fsSL https://github.com/anything-that-has-blood/bloodrush/releases/latest/download/install.sh | sh
          echo "$HOME/.local/bin" >> "$GITHUB_PATH"
      - name: Start the server
        run: docker compose up --detach --wait
      - name: Test
        run: bloodrush test
        env:
          BLOODRUSH_SECRET_PASSWORD: ${{ secrets.API_PASSWORD }}
```

For another environment, add `BLOODRUSH_ENV: staging` to `env`, or `--env staging` to the command.

## Results as JSON

```sh
bloodrush test --output-format json
```

```json
{
  "passed": 1,
  "failed": 1,
  "tests": [
    {"name": "create-user", "kind": "request", "passed": true, "status": 201, "seconds": 0.012300, "problems": []},
    {"name": "delete-user", "kind": "request", "passed": false, "status": 404, "seconds": 0.004100, "problems": ["status is 404, expected 200 or 204"]}
  ]
}
```

`status` and `seconds` are `null` if no response arrived. A load test has `requestsPerSec` instead of `status`. The exit status is the same as without this option.
