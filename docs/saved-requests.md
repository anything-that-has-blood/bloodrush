title: Saved requests
lead: Give a request a name in `bloodrush.toml`, keep the file with your code, and send the request with `bloodrush run`.

Create a file `bloodrush.toml` in the folder of your project:

```toml
[request.user]
send = "http://localhost:8080/users/7"

[request.create-user]
send = "POST http://localhost:8080/users name=Ada age:=36"
```

`send` is what you would type after `bloodrush`. Now send a request by its name:

```sh
bloodrush run create-user
```

```http
HTTP/1.1 201 Created
Content-Type: application/json
Location: /users/7
Content-Length: 30

{
    "id": 7,
    "name": "Ada",
    "age": 36
}
```

Bloodrush looks for `bloodrush.toml` in the current folder, then in the folders above it. So `run` works everywhere in the project.

> `bloodrush run` and `bloodrush test` execute the commands in `bloodrush.toml`, as `make` executes a Makefile. If you do not trust a repository, read the file first.

## List the requests

`run` without a name lists what is in the file:

```sh
bloodrush run
```

```text
user         http://localhost:8080/users/7
create-user  POST http://localhost:8080/users name=Ada age:=36
```

## Change a request once

Headers, parameters, fields and options after the name are added to the saved request. A JSON field that is already there gets the new value:

```sh
bloodrush run create-user name=Grace X-Team:core
```

Bloodrush sends:

```http
POST /users HTTP/1.1
X-Team: core

{
    "name": "Grace",
    "age": 36
}
```

All options work here, for example `--offline` to see the request without sending it, or `--select` to print one value:

```sh
bloodrush run create-user --offline
bloodrush run create-user --select id
```

`run` does not read standard input by itself. Add `@-` to [send it as the body](scripting#standard-input).

## Values with spaces

`send` is split into words as in a shell, with quotes and backslashes:

```toml
[request.create-user]
send = "POST http://localhost:8080/users name='Ada Lovelace' age:=36"
```

A list of words needs no quotes inside:

```toml
[request.create-user]
send = ["POST", "http://localhost:8080/users", "name=Ada Lovelace", "age:=36"]
```

Bloodrush does not start a shell for `send`. `$HOME`, `*` and `|` have no special meaning; use [variables](environments) instead.

## Files

Write `{{dir}}/` before the path of a file. It stands for the folder of `bloodrush.toml`, so the request works wherever you call `run`:

```toml
[request.import]
send = "POST http://localhost:8080/import @{{dir}}/data/users.json"
```

Without `{{dir}}`, a path is relative to your current folder, as in any other command.

## Save a load test

A load test has a table of its own. `request` names a saved request, and `options` are those of [`bloodrush load`](load-options):

```toml
[load.create-user-load]
request = "create-user"
options = "-n 2000 -c 50"
```

```sh
bloodrush run create-user-load
```

This is the same as `bloodrush load -n 2000 -c 50` with the saved request, and prints the same [report](report).

## Next steps

- [Environments and variables](environments) to use one file for your machine and for staging
- [Secrets](secrets) for passwords and API keys
- [Tests](tests) to check the responses
