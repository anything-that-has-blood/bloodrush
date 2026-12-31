title: curl commands
lead: Turn a curl command into a Bloodrush command, or a Bloodrush request into a curl command.

Write `bloodrush` in front of a curl command:

```sh
bloodrush curl -X PUT http://localhost:8080/users/7 \
  -H 'Content-Type: application/json' -H 'X-Team: core' \
  -d '{"name": "Ada", "age": 36}'
```

Bloodrush prints its own command for the same request, and sends nothing:

```text
bloodrush PUT http://localhost:8080/users/7 X-Team:core name=Ada age:=36
```

Headers that Bloodrush sends anyway are left out. JSON becomes fields if the fields make the same JSON, or else `--raw`.

## Copy a request from the browser

In the network panel of the developer tools, choose "Copy as cURL" for a request. Type `bloodrush` and a space in the terminal, and paste:

```sh
bloodrush curl 'https://app.example.com/api/users?page=2' \
  -X 'POST' \
  -H 'accept: application/json' \
  -H 'content-type: application/json' \
  -b 'session=k3x9; theme=dark' \
  --data-raw '{"name":"Ada","tags":["admin"]}' \
  --compressed
```

```text
bloodrush 'https://app.example.com/api/users?page=2' accept:application/json 'Cookie:session=k3x9; theme=dark' name=Ada 'tags:=["admin"]'
```

On Windows, copy the variant for bash and not the one for cmd.

> The command contains the cookies and tokens of your browser. Remove them before you share it.

## What cannot be converted

An option that Bloodrush does not know, or cannot do in the same way, is an error and never ignored:

```text
$ bloodrush curl --retry 3 localhost:8080/
bloodrush: error: the curl option --retry cannot be converted
```

| curl | Instead |
|---|---|
| `-d @FILE` | `--data-binary @FILE`, because `-d` removes the line breaks of the file. For JSON, `-d @FILE` is converted. |
| `-T FILE` | `-X PUT --data-binary @FILE` |
| `[]` or `{}` in the URL | Add `-g` if they belong to the URL. Without it, curl reads them as a pattern for several requests. |
| `-c FILE`, `-b FILE` | [`--session`](sessions) of Bloodrush |

Two commands are converted but do not behave the same:

- `-k` becomes `--insecure`, which Bloodrush [refuses for HTTPS](https#use-another-certificate-authority).
- With `-L -X PUT`, curl sends `PUT` again after a `303`. Bloodrush [sends `GET`](redirects#method-and-body).

## Print a curl command

Add `--curl` to a request to get the curl command for it, for example for a bug report. Nothing is sent:

```sh
bloodrush --curl POST :8080/users name=Ada age:=36 X-Team:core
```

```text
curl http://localhost:8080/users -H 'Accept: application/json, */*;q=0.5' -H 'Content-Type: application/json' -H 'X-Team: core' --compressed -d '{"name":"Ada","age":36}'
```

It works for [saved requests](saved-requests) too:

```sh
bloodrush run create-user --curl
```

> The curl command contains the passwords, tokens and cookies of the request, also those from a [session](sessions), from `.netrc` or from the [vault](secrets). Remove them before you share it.

| Option of the request | In the curl command |
|---|---|
| `--follow`, `--timeout`, `--proxy`, `--verify=FILE`, `--auth`, `--output` | The option of curl that does the same |
| `--verbose`, `--select` and others that change what is printed | Left out |
| `--compress` | An error, because curl cannot compress a body |

`HEAD` with a body is an error too. So is a body that is binary or larger than 128 KiB, unless it comes from a file: send it with `@FILE`.
