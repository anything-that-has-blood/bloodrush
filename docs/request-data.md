title: Headers, parameters and data
lead: Write headers, URL parameters and body fields after the URL. The character between a name and its value decides which one it becomes.

```sh
bloodrush PUT :8080/users/7 \
  X-Team:core \      # header
  notify==true \     # URL parameter
  name=Ada \         # JSON field, a string
  age:=36            # JSON field, a number
```

Bloodrush sends this request:

```http
PUT /users/7?notify=true HTTP/1.1
Host: localhost:8080
User-Agent: bloodrush/0.2.0
Accept-Encoding: gzip, deflate
Accept: application/json, */*;q=0.5
Connection: keep-alive
Content-Type: application/json
Content-Length: 23
X-Team: core

{
    "name": "Ada",
    "age": 36
}
```

The order does not matter, and each kind can be used as often as you need. `bloodrush load` takes the same arguments.

## All forms

| You write | Bloodrush sends |
|---|---|
| `X-Team:core` | The header `X-Team: core` |
| `page==2` | `?page=2` at the end of the URL |
| `name=Ada` | `"name": "Ada"` in the JSON body |
| `age:=36` | `"age": 36` in the JSON body. The value is JSON: a number, `true`, `null`, an array or an object. |
| `address[city]=Rome` | `"address": {"city": "Rome"}`, as [JSON](json) describes |
| `photo@ada.png` | The file as an upload, with [`--form`](forms) |
| `@user.json` | The file as the whole body |

With `--form`, `name=Ada` becomes a form field instead of a JSON field.

## Strings and numbers

`=` always sends a string, also if the value looks like a number. Use `:=` for everything that is not a string:

```sh
bloodrush POST :8080/users zip=00184 age:=36 \
  active:=true 'tags:=["admin"]'
```

```json
{
    "zip": "00184",
    "age": 36,
    "active": true,
    "tags": [
        "admin"
    ]
}
```

## URL parameters

`==` encodes the value for the URL, so spaces and `&` need no attention:

```sh
bloodrush :8080/users q=='Ada & Grace' page==2
```

```http
GET /users?q=Ada+%26+Grace&page=2 HTTP/1.1
```

Parameters that are already in the URL stay as they are, and the new ones come after them.

## Values from files

Put `@` and a path after the separator to read the value from a file:

```sh
bloodrush POST :8080/posts \
  X-Api-Key:@key.txt \   # header
  title=Notes \
  body=@notes.txt \      # text of the file
  meta:=@meta.json       # JSON of the file
```

```http
POST /posts HTTP/1.1
X-Api-Key: k-123
Content-Type: application/json

{
    "title": "Notes",
    "body": "Meeting at ten\n",
    "meta": {
        "tags": [
            "work"
        ],
        "pinned": true
    }
}
```

`name==@path` does the same for a URL parameter. A line break at the end of the file is removed from headers and URL parameters, and kept in fields.

## Special characters in names

Put a backslash before `:`, `=` or `@` if it belongs to the name. Quote the argument, so that the shell does not remove the backslash.

```sh
bloodrush POST :8080/events 'time\:zone=UTC'
```

```json
{
    "time:zone": "UTC"
}
```

If a name begins with a dash, put `--` before it. Nothing after `--` is read as an option.

```sh
bloodrush POST :8080/flags -- -verbose=yes
```

```json
{
    "-verbose": "yes"
}
```

## Quotes in the shell

Quote an argument if it has a space or a character that your shell treats specially, such as `?`, `&`, `*`, `;` or square brackets:

```sh
bloodrush ':8080/users?limit=5' 'X-Note:from the shell' 'address[city]=Rome'
```
