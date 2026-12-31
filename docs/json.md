title: JSON
lead: Fields after the URL are sent as a JSON object. Square brackets in a name make nested objects and arrays.

```sh
bloodrush POST :8080/users name=Ada age:=36 'address[city]=Rome' 'tags[]=admin'
```

```http
POST /users HTTP/1.1
Accept: application/json, */*;q=0.5
Content-Type: application/json
Content-Length: 66

{
    "name": "Ada",
    "age": 36,
    "address": {
        "city": "Rome"
    },
    "tags": [
        "admin"
    ]
}
```

Bloodrush sets `Content-Type` and `Accept`. Write one of these headers yourself to replace it.

## Strings and other values

`=` always makes a string: `age=36` sends `"36"`. `:=` takes a JSON value: a number, `true`, `false`, `null`, an array or an object.

```sh
bloodrush POST :8080/users name=Ada age:=36 active:=true manager:=null \
  'address:={"city": "Rome"}'
```

```json
{
    "name": "Ada",
    "age": 36,
    "active": true,
    "manager": null,
    "address": {
        "city": "Rome"
    }
}
```

If the value is not valid JSON, nothing is sent:

```text
$ bloodrush POST :8080/users 'name:="Ada'
bloodrush: error: invalid argument 'name:="Ada': not valid JSON at line 1, column 1; use = for a string
```

## Objects

Each pair of brackets is one level:

```sh
bloodrush POST :8080/users name=Ada \
  'address[city]=Rome' 'address[geo][lat]:=41.9'
```

```json
{
    "name": "Ada",
    "address": {
        "city": "Rome",
        "geo": {
            "lat": 41.9
        }
    }
}
```

## Arrays

Empty brackets add an element. A number sets the element at that index, and elements that are missing before it become `null`.

```sh
bloodrush POST :8080/users 'tags[]=admin' 'tags[]=staff' 'scores[2]:=10'
```

```json
{
    "tags": [
        "admin",
        "staff"
    ],
    "scores": [
        null,
        null,
        10
    ]
}
```

To send an array instead of an object, begin with the brackets:

```sh
bloodrush POST :8080/users '[0][name]=Ada' '[1][name]=Grace'
```

```json
[
    {
        "name": "Ada"
    },
    {
        "name": "Grace"
    }
]
```

## JSON that you already have

Send a file, or a text with `--raw`:

```sh
bloodrush POST :8080/users @user.json
bloodrush POST :8080/users --raw '{"name": "Ada"}'
```

Standard input works too:

```sh
echo '{"name": "Ada"}' | bloodrush POST :8080/users
```

[Standard input](scripting#standard-input) is the body only if the command has no other one.

`Content-Type` is `application/json` unless you set another one. For a file it depends on the extension, such as `text/plain` for `.txt`. A body like this cannot be combined with fields.

## Brackets in names

Put a backslash before a bracket that belongs to the name. Before a number, a backslash makes it a name instead of an index.

```sh
bloodrush POST :8080/users 'a\[b\]=1' 'years[\2024]=yes'
```

```json
{
    "a[b]": "1",
    "years": {
        "2024": "yes"
    }
}
```

## Errors and limits

One name cannot be an object and an array at the same time. Bloodrush marks the place and sends nothing:

```text
$ bloodrush POST :8080/users 'tags[main]=admin' 'tags[]=staff'
bloodrush: error: JSON key Type Error: Cannot perform 'append' based access on 'tags' which has a type of 'object' but this operation requires a type of 'array'.
tags[]
    ^^
```

The highest index is 999,999, and names can have 100 levels.
