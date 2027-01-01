title: Output and formatting
lead: Choose which parts of the request and the response Bloodrush prints, or print a single value of a JSON body.

```sh
bloodrush --verbose PATCH :8080/users/7 age:=37
```

`--verbose`, or `-v`, prints the request and the response:

```http
PATCH /users/7 HTTP/1.1
Host: localhost:8080
User-Agent: bloodrush/0.8.0
Accept-Encoding: gzip, deflate
Accept: application/json, */*;q=0.5
Connection: keep-alive
Content-Type: application/json
Content-Length: 10

{
    "age": 37
}

HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 17

{
    "id": 7,
    "age": 37
}
```

Without an option, Bloodrush prints the response headers and the body in a terminal, and only the body in a pipe or a file.

## Choose the parts

| Option | Prints |
|---|---|
| `--headers`, `-h` | Response headers |
| `--body`, `-b` | Response body |
| `--meta`, `-m` | Times of the response |
| `--verbose`, `-v` | Request and response, also of redirects |
| `-vv` | The same, and the times |

For any other combination, give the letters of the parts to `--print`, or `-p`:

| Letter | Part |
|---|---|
| `H` | Request headers |
| `B` | Request body |
| `h` | Response headers |
| `b` | Response body |
| `m` | Times of the response |

This prints the headers of both and no body:

```sh
bloodrush --print=Hh :8080/users/7
```

`--all` also prints the requests and responses in between, such as redirects. `--history-print`, or `-P`, selects their parts separately. This prints only the headers of the redirects, and the whole last response:

```sh
bloodrush --follow --all -P h -p hb :8080/old
```

The times look like this:

```text
DNS lookup: 0.000762s
Connect: 0.000166459s
First byte: 0.000092s
Elapsed time: 0.001033209s
```

## Sort and indent

In a terminal, or with `--pretty`, `--sorted` sorts header names and the keys of JSON objects. `--format-options` sets the details, separated by commas:

```sh
bloodrush --format-options=json.indent:2,json.sort_keys:true :8080/users/7
```

| Option | Default |
|---|---|
| `headers.sort` | `false` |
| `json.format` | `true` |
| `json.indent` | `4` |
| `json.sort_keys` | `false` |
| `xml.format` | `true` |
| `xml.indent` | `2` |

`--response-mime=application/json` formats a body as JSON if the server gives it the wrong type.

## Colors

`--style`, or `-s`, selects the colors:

```sh
bloodrush --style=monokai :8080/users/7
```

| Style | Colors |
|---|---|
| `auto` | The 16 colors of the terminal, so they follow its theme. This is the default. |
| `monokai`, `dracula`, `gruvbox` | For a dark background |
| `solarized` | For a light or a dark background |

To use a style for every request, put it into the [configuration](configuration). `--pretty=format` and the environment variable `NO_COLOR` turn colors off.

## Charsets

Text is converted to UTF-8 from the charset in `Content-Type`. If the server gives the wrong one or none, set it with `--response-charset`:

```sh
bloodrush --response-charset=windows-1251 :8080/old-page
```

Supported are `utf-8`, `iso-8859-1`, `-2`, `-5`, `-7`, `-9` and `-15`, `windows-1250` to `windows-1254`, and `koi8-r`.

## Print one value

`--select` prints a value of a JSON response and nothing else:

```sh
bloodrush --select name :8080/users/7
```

```text
Ada
```

Strings are printed without quotes, so the value can go straight into a variable:

```sh
TOKEN=$(bloodrush --select access_token POST :8080/login user=ada password=secret)
```

The path describes where the value is. These paths belong to this response of `:8080/users`:

```json
{
    "items": [
        {
            "id": 7,
            "name": "Ada",
            "age": 36
        },
        {
            "id": 8,
            "name": "Grace",
            "age": 45
        }
    ],
    "total": 2
}
```

| Path | Prints |
|---|---|
| `total` | `2` |
| `items[0].name` | `Ada` |
| `items[-1].name` | `Grace`, from the last element |
| `items[].name` | `Ada` and `Grace`, each on its own line |
| `items[0]` | `{"id":7,"name":"Ada","age":36}` |
| `.` | The whole body, on one line |

Quote a name that has a dot or a bracket: `limits."api.read"`. Quote the whole path as well if your shell treats square brackets specially:

```sh
bloodrush --select 'items[].name' :8080/users
```

If a value is missing, Bloodrush prints an error and exits with status 1. With `[]`, every element must have the value; an empty array prints nothing. `--select` cannot be combined with `--offline`, `--download` or options that print something else, such as `-v`.

## Colors and formatting

`--pretty` controls colors and the indentation of JSON:

| Value | Result |
|---|---|
| `all` | Both, the default in a terminal |
| `colors` | Only colors |
| `format` | Only indentation |
| `none` | Neither, the default in a pipe or a file |

```sh
bloodrush --pretty=format :8080/users > users.json
```

Headers and JSON keys stay in the order of the server, and numbers keep their digits: `1.10` stays `1.10`. If the environment variable `NO_COLOR` is set, no colors are printed.

## Print nothing

`--quiet`, or `-q`, prints only errors and warnings, and `-qq` only errors. The [exit status](scripting) still tells you the result.

```sh
bloodrush --quiet --check-status :8080/health
```

## Binary data and control characters

A terminal cannot show binary data, so Bloodrush prints a notice instead:

```text
+-----------------------------------------+
| NOTE: binary data not shown in terminal |
+-----------------------------------------+
```

Save such a body with [`--download`](downloads) or `>`. Control characters in a response are escaped, so that it cannot change the state of your terminal. A body that is formatted or shown in a terminal can have at most 1 GiB.
