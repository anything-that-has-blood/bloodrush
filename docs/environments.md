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

## What you can insert

| In the file | Replaced by |
|---|---|
| `{{host}}` | The variable `host` from the environment, or else from `[vars]` |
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
