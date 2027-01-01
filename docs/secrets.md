title: Secrets
lead: `bloodrush vault` stores passwords and API keys encrypted on your machine, so that they are not in `bloodrush.toml`.

Store a secret:

```sh
bloodrush vault set password
```

Bloodrush asks for the value and does not show it while you type. Then use it in `bloodrush.toml`:

```toml
[vars]
host = "http://localhost:8080"

[request.login]
send = "POST {{host}}/login user=ada password={{secret.password}}"
```

You can commit this file. Everybody who uses it stores their own password.

## Commands

```sh
bloodrush vault get password
```

| Command | Meaning |
|---|---|
| `bloodrush vault set NAME` | Asks for the value and stores it |
| `bloodrush vault get NAME` | Prints the value |
| `bloodrush vault list` | Prints the names, never the values |
| `bloodrush vault remove NAME` | Deletes the secret |

The value is never an argument, because the shell would keep it in its history. In a script, send it to standard input:

```sh
op read op://work/users-api/password | bloodrush vault set password
```

`vault list` shows the environment of a secret after its name:

```text
password
password  staging
```

## A secret for one environment

```sh
bloodrush vault set password --env staging
```

`{{secret.password}}` is then this value with `--env staging`. An environment without a value of its own uses the one that you stored without `--env`.

## A user name and password for many requests

Put the credentials into a table `[auth.NAME]`, and name it in each request:

```toml
[auth.ada]
type = "basic"
user = "ada"
password = "{{secret.password}}"

[request.account]
send = "{{host}}/account"
auth = "ada"
```

```sh
bloodrush run account
```

Bloodrush sends:

```http
GET /account HTTP/1.1
Authorization: Basic YWRhOnNlY3JldA==
```

`type` is `basic`, `digest` or `aws`. For a token, see [Tokens that refresh](tokens).

## Secrets in CI

A CI job has no vault. Set an environment variable instead: `BLOODRUSH_SECRET_` and the name in upper case, with `_` for `-` and `.`.

| Secret | Variable |
|---|---|
| `password` | `BLOODRUSH_SECRET_PASSWORD` |
| `api-key` | `BLOODRUSH_SECRET_API_KEY` |

If the variable is set, it has precedence over the vault. [Tests](tests#github-actions) has a complete job.

## Where secrets are stored

The vault is the file `vault.json` in the [configuration folder](configuration). Names and values are encrypted with AES-256-GCM. The key is stored separately:

| System | Place of the key |
|---|---|
| macOS | The keychain |
| Linux with `secret-tool` | The secret service of the desktop, such as GNOME Keyring |
| Linux without `secret-tool` | The file `vault.key` next to the vault, which only your user can read |

On a server, `secret-tool` can be installed without a running secret service. `vault set` then fails. Set `BLOODRUSH_VAULT_KEY=file` to use `vault.key`.

A secret belongs to the folder of the project. A `bloodrush.toml` in another folder cannot use it. If you move or rename the project folder or the configuration folder, store the secrets again.

## What the vault protects

The encryption protects the file: in a backup, in a synced folder, or from other users of the machine. It does not protect a secret from programs that run as your user, because they can start `bloodrush vault get` too. If the key is in `vault.key`, a copy of the whole folder contains both the vault and its key.
