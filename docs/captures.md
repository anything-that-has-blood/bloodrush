title: Test a sequence of requests
lead: Take a value from one response and use it in the requests after it, for example the `id` of a user that you have just created.

Write a table `capture` below the request that has the value. `id = "id"` takes the field `id` of the JSON response and makes it the variable `{{id}}`:

```toml
[vars]
host = "http://localhost:8080"

[request.create]
send = "POST {{host}}/users name=Ada age:=36"
expect.status = 201
capture.id = "id"

[request.read]
send = "{{host}}/users/{{id}}"
expect.status = 200
expect.body.name = "Ada"

[request.update]
send = "PATCH {{host}}/users/{{id}} age:=37"
expect.status = 200
expect.body.age = 37

[request.delete]
send = "DELETE {{host}}/users/{{id}}"
expect.status = 204

[request.read-deleted]
send = "{{host}}/users/{{id}}"
expect.status = 404
```

`bloodrush test` runs the requests in the order of the file, so this creates a user, reads, changes and deletes it, and checks that it is gone:

```sh
bloodrush test
```

```text
ok    create        201  2.6 ms
ok    read          200  0.9 ms
ok    update        200  0.9 ms
ok    delete        204  0.7 ms
ok    read-deleted  404  0.7 ms

5 passed, 0 failed
```

## What a capture can take

The name before `=` is the variable, and the text after it a [path](output#print-one-value) as for `--select`:

```toml
[request.login]
send = "POST {{host}}/login user=ada password={{secret.password}}"

[request.login.capture]
token = "access_token"
team = "user.teams[0].id"
```

| Rule | Meaning |
|---|---|
| One value | The path must give exactly one value. If there is none, or a path with `[]` gives several, the test fails. |
| All or nothing | If one path of the table fails, the request captures nothing |
| Text | A string is inserted without quotes, and any other value as JSON |
| Order | The value is there for requests that run later in the same `bloodrush test` |
| Precedence | [`--var`](environments#set-a-variable-for-one-command), then captured values, then `[env.NAME]` and `[vars]` |

A request with a `capture` table is a test also without `expect`. Nothing is stored: the next `bloodrush test` captures the values again.

For the token of a login, [`[auth.NAME]`](tokens) is simpler: it works with `bloodrush run` too, and renews the token.

## When a request fails

A request captures its values only if the response is as expected. Here `create` got another status than its test expects. The requests that need `{{id}}` then fail too, and are not sent, also if `[vars]` has an `id`:

```text
FAIL  create        201  2.0 ms
      status is 201, expected 200
FAIL  read
      {{id}} is captured by `create`, which failed
FAIL  update
      {{id}} is captured by `create`, which failed
FAIL  delete
      {{id}} is captured by `create`, which failed
FAIL  read-deleted
      {{id}} is captured by `create`, which failed

0 passed, 5 failed
```

If the response does not have the value, the reason names the path:

```text
FAIL  create  201  2.0 ms
      cannot capture id: the response has no 'user', so 'user.id' leads nowhere
```

> Messages show captured values and those of `--var`. Only [secrets](secrets) and tokens are replaced by `***`.

## Run some of the requests

Names on the command line run in the order in which you write them. Bloodrush never runs a request that you did not name, so include the one that has the value:

```sh
bloodrush test create read
```

`bloodrush test read` alone has no `id`:

```text
FAIL  read
      {{id}} is captured by `create`, which did not run before; set it with --var id=VALUE
```

Set it for this command with [`--var`](environments#set-a-variable-for-one-command). `bloodrush run` never captures values, so it needs `--var` as well:

```sh
bloodrush test read --var id=7
bloodrush run read --var id=7
```

A default in `[vars]`, such as `id = 7`, works too. It is used when `create` does not run.
