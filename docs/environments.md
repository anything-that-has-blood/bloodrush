title: Environments and variables
lead: Put the address of the server into a variable, and give it another value for staging.

```toml
[vars]
host = "http://localhost:8080"

[env.staging]
host = "https://staging.example.com"

[request.user]
send = "{{host}}/users/7"
```

`{{host}}` is replaced by the value from `[vars]`:

```sh
bloodrush run user
```

Bloodrush sends:

```http
GET /users/7 HTTP/1.1
Host: localhost:8080
```

With `--env staging`, the values of `[env.staging]` replace those of `[vars]`:

```sh
bloodrush run user --env staging
```

Bloodrush sends:

```http
GET /users/7 HTTP/1.1
Host: staging.example.com
```

Variables that the environment does not have keep the value from `[vars]`.

## Choose an environment for all commands

Set `BLOODRUSH_ENV` to use an environment without `--env`:

```sh
export BLOODRUSH_ENV=staging
bloodrush run user
```

`--env` has precedence. An environment that the file does not have is an error, so a typing mistake never sends a request to the wrong server.

## Set a variable for one command

`--var` gives a variable a value for one `bloodrush run` or `bloodrush test`:

```sh
bloodrush run user --var host=http://localhost:9090
```

Repeat it for more than one variable. If a name comes twice, the last value is used. The value has precedence over `[env.NAME]`, `[vars]` and [captured values](captures), and is plain text. The variable does not have to be in the file:

```toml
[request.user]
send = "{{host}}/users/{{id}}"
```

```sh
bloodrush run user --var id=7
```

A name that the request does not use is an error, so a typing mistake does not go unnoticed:

```text
$ bloodrush run user --var idd=7
bloodrush: error: --var: no request here uses {{idd}}; did you mean "id"?
```

Without `--var`, `bloodrush run user id=7` adds the field `id` to the body instead. A secret cannot be set with `--var`; use [`BLOODRUSH_SECRET_NAME`](secrets#secrets-in-ci).

## What you can insert

| In the file | Replaced by |
|---|---|
| `{{host}}` | The variable `host` from the environment, or else from `[vars]`. [`--var`](environments#set-a-variable-for-one-command) and [captured values](captures) have precedence. |
| `{{secret.password}}` | A value from the [vault](secrets) |
| `{{$USER}}` | The environment variable `USER` of your shell |
| `{{dir}}` | The folder of `bloodrush.toml`, for [files](saved-requests#files) |

A value always stays in one piece. If `name` is `Ada Lovelace`, `name={{name}}` is still one field. A value is always plain text, also if it begins with `@` or `=`. A placeholder without a value is an error, and nothing is sent.

In a URL, a value is inserted as it is, so `?`, `&` and `#` in it keep their meaning there. Write a URL parameter with `==` instead, which encodes them:

```toml
[vars]
host = "http://localhost:8080"
team = "R&D #2"

[request.search]
send = "{{host}}/users team=={{team}}"
```

Bloodrush sends:

```http
GET /users?team=R%26D+%232 HTTP/1.1
```

Values in `[vars]` and `[env]` can contain `{{secret.password}}` and `{{$USER}}`, but no other variables.

To send two braces as they are, write a backslash before them, in a TOML string with single quotes:

```toml
[request.template]
send = 'POST {{host}}/templates text=\{{name}}'
```
