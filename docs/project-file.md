title: bloodrush.toml
lead: Every table and key of the project file, and the commands that use it.

```toml
[vars]
host = "http://localhost:8080"

[env.staging]
host = "https://staging.example.com"

[auth.api]
command = "bloodrush run login --select access_token"
expires = "50m"

[request.login]
send = "POST {{host}}/login user=ada password={{secret.password}}"

[request.create-user]
send = "POST {{host}}/users name=Ada age:=36"
auth = "api"

[request.create-user.expect]
status = 201
time = "500ms"
headers.content-type = "application/json"
body.name = "Ada"

[request.create-user.capture]
id = "id"

[request.delete-user]
send = "DELETE {{host}}/users/{{id}}"
auth = "api"
expect.status = 204

[load.create-user-load]
request = "create-user"
options = "-n 2000 -c 50"

[load.create-user-load.expect]
success = 100
rate = 1000
p99 = "50ms"
```

Bloodrush uses the first `bloodrush.toml` that it finds in the current folder or above it. A table or key that it does not know is an error with the line number. Times need a unit, such as `500ms`, `30s` or `1m30s`. Names have letters, digits, `-`, `_` and `.`; a request and a load test cannot have the same name.

## Commands

| Command | Meaning |
|---|---|
| `bloodrush run` | Lists the requests and load tests |
| `bloodrush run NAME` | Sends a request, or runs a load test. Options, headers and fields after the name are added. |
| `bloodrush test` | Tests all requests that have an `expect` or `capture` table, in the order of the file |
| `bloodrush test NAME...` | Tests only these requests and load tests, in this order |
| `bloodrush vault set NAME` | Stores a secret, from the terminal or standard input |
| `bloodrush vault get NAME` | Prints a secret |
| `bloodrush vault remove NAME` | Deletes a secret |
| `bloodrush vault list` | Prints the names of the secrets |

| Option | Meaning |
|---|---|
| `--env NAME` | Uses the environment `[env.NAME]`. For all commands except `vault list`. |
| `--var NAME=VALUE` | Sets a [variable for one command](environments#set-a-variable-for-one-command). Can be repeated. For `run` and `test`. |
| `--refresh` | Makes a new token first. For `run` and `test`. |
| `--load` | Includes all load tests. For `test`. |
| `--output-format json` | Prints the [results as JSON](tests#results-as-json). For `test`, and for `run` without a name. |

## Variables

| Table | Meaning |
|---|---|
| `[vars]` | Variables for all environments: strings, whole numbers, `true` and `false` |
| `[env.NAME]` | Variables for one [environment](environments). They replace those of `[vars]`. |

| Placeholder | Replaced by |
|---|---|
| `{{name}}` | A variable of `--var`, of a [`capture`](captures) table, of `[env.NAME]` or of `[vars]`, in this order |
| `{{secret.NAME}}` | A secret from the [vault](secrets), or `BLOODRUSH_SECRET_NAME` |
| `{{$NAME}}` | An environment variable |
| `{{dir}}` | The folder of `bloodrush.toml` |
| `\{{` | Two braces |

Placeholders work in `send`, `options`, `[vars]`, `[env.NAME]` and the credentials of `[auth.NAME]`. They do not work in `command`, because the shell would execute what a value contains, and not in `expect`.

## [request.NAME]

| Key | Meaning |
|---|---|
| `send` | The request, as you would type it after `bloodrush`. A string, or a list of words. It cannot begin with `load`; a load test has its own table. |
| `auth` | The name of an `[auth.NAME]` table |
| `expect` | What a [test](tests) checks |
| `capture` | The [values](captures) that a test takes from the response |

## [load.NAME]

| Key | Meaning |
|---|---|
| `request` | The name of a request, whose `send` and `auth` this load test uses |
| `send` | Instead of `request`: a request of its own |
| `auth` | The name of an `[auth.NAME]` table. Replaces that of the request. |
| `options` | [Options of `bloodrush load`](load-options). A string, or a list of words. |
| `expect` | The limits of a [test](tests#limits-for-a-load-test) |

## [auth.NAME]

| Key | Meaning |
|---|---|
| `type` | `basic`, `digest` or `aws`, for `user` and `password`. `command` and `token` are always `bearer`. |
| `command` | A shell command that prints a [token](tokens) |
| `expires` | How long to use that token, such as `50m`. Without it, until the server answers `401`. |
| `token` | A token that does not change |
| `user`, `password` | The credentials for `basic` and `digest`, or the access key and the secret key for `aws` |

## [request.NAME.expect]

| Key | Meaning |
|---|---|
| `status` | The status code, or a list such as `[200, 204]` |
| `time` | The longest time for the whole response, such as `"500ms"` |
| `headers.NAME` | A text that the header contains |
| `body."PATH"` | The value at a [path](output#print-one-value) of the JSON body. A table such as `[request.NAME.expect.body.address]` checks only the fields that it lists. |
| `within` | Repeats the request until all of this is true, for at most this time, such as `"30s"`. [Also a `POST`](tests#wait-for-a-server-that-starts). |

## [request.NAME.capture]

| Key | Meaning |
|---|---|
| `VARIABLE` | The [path](output#print-one-value) of the value in the JSON body, such as `"user.id"` |

## [load.NAME.expect]

| Key | Meaning |
|---|---|
| `success` | The lowest percentage of requests with a status from 200 to 399 |
| `rate` | The lowest number of requests per second |
| `p50`, `p95`, `"p99.9"` or any other percentile | The highest latency for this share of the requests, such as `"50ms"` |
