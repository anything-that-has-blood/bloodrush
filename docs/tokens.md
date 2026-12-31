title: Tokens that refresh
lead: Tell Bloodrush which command makes a token. It runs the command when it needs one, and again when the token has expired.

This project gets a token from its own login request:

```toml
[vars]
host = "http://localhost:8080"

[request.login]
send = "POST {{host}}/login user=ada password={{secret.password}}"

[auth.api]
command = "bloodrush run login --select access_token"
expires = "50m"

[request.account]
send = "{{host}}/account"
auth = "api"
```

`auth = "api"` adds the token to a request:

```sh
bloodrush run account
```

Bloodrush sends:

```http
GET /account HTTP/1.1
Authorization: Bearer 9f2c71d4e8
```

`command` can be any shell command that prints the token and nothing else. Bloodrush runs it in the folder of `bloodrush.toml`.

## When the command runs

- There is no token yet, or the time in `expires` is over.
- The server answers `401` to a token that was stored earlier. Bloodrush then makes a new one and sends the request once more. You see only the second response. If that is `401` too, Bloodrush does not try again.
- You ask for a new token with `--refresh`:

```sh
bloodrush run account --refresh
```

`--offline` prints a request with its token, so it runs the command as well if there is none yet.

In all other cases Bloodrush uses the token that it has. It is in the [vault](secrets), one for each environment. If several `bloodrush` processes need a token at the same time, one of them runs the command and the others use its token.

Set `expires` a little shorter than the server does, such as `50m` for a token that is valid for an hour. Without `expires`, a token is used until the server answers `401`.

For a [load test](saved-requests#save-a-load-test), the token is made before the start and never during the test. Add `--refresh` before a long test, so that it begins with a new token.

## A command line tool of your cloud

```toml
[auth.google]
command = "gcloud auth print-access-token"
expires = "50m"

[vars]
project = "my-project"

[request.buckets]
send = "https://storage.googleapis.com/storage/v1/b project=={{project}}"
auth = "google"
```

## A refresh token that changes

Some servers give you a new refresh token each time and make the old one invalid. A small script stores the new one:

```toml
[request.refresh]
send = [
  "--form", "POST", "{{host}}/token",
  "grant_type=refresh_token",
  "refresh_token={{secret.refresh-token}}",
]

[auth.api]
command = "sh refresh.sh"
expires = "50m"
```

`refresh.sh`:

```sh
set -e
answer=$(bloodrush run refresh --check-status)
echo "$answer" | jq -r .refresh_token | bloodrush vault set refresh-token
echo "$answer" | jq -r .access_token
```

Store the first refresh token yourself with `bloodrush vault set refresh-token`.

The command has the environment variable `BLOODRUSH_ENV`, so with `--env staging` the script reads and stores the secrets of staging.

## A token that does not change

```toml
[auth.api]
token = "{{secret.api-token}}"
```

To send one request with other credentials, write them after the name:

```sh
bloodrush run account -A basic -a ada:secret
```

## If the command fails

Bloodrush does not send the request, and prints what the command wrote to standard error. Here, the password is missing:

```text
$ bloodrush run account
bloodrush: error: no value for {{secret.password}}: store it with `bloodrush vault set password`
bloodrush: error: the command of [auth.api] failed with exit status 1
```

A command cannot use the token that it makes: in the first example, `login` must not have `auth = "api"`.
