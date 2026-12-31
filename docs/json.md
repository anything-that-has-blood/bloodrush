title: JSON and nested JSON
lead: Fields are sent as a JSON object by default. Square brackets in a name build nested objects and arrays.

```sh
bloodrush POST :8080/users name=Ada age:=36 active:=true \
  tags:='["admin", "staff"]'
```

```json
{
    "name": "Ada",
    "age": 36,
    "active": true,
    "tags": ["admin", "staff"]
}
```

A JSON request has `Content-Type: application/json` and `Accept: application/json, */*;q=0.5`. A header item with the same name replaces the default.

## Strings and other values

`=` always makes a string, so `age=36` sends `"36"`. `:=` parses its value as JSON, and an invalid value is an error before anything is sent. With `:=@`, the JSON comes from a file.

## Objects

A path in brackets places the value inside an object:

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

Empty brackets append to an array. A number sets the element with that index, and elements that are missing in between become `null`.

```sh
bloodrush POST :8080/users 'tags[]=admin' 'tags[]=staff' 'scores[2]:=10'
```

```json
{
    "tags": ["admin", "staff"],
    "scores": [null, null, 10]
}
```

## Arrays at the top level

Leave out the name to send an array instead of an object:

```sh
bloodrush POST :8080/batch '[0][name]=Ada' '[1][name]=Grace'
```

```json
[
    {"name": "Ada"},
    {"name": "Grace"}
]
```

## Brackets and numbers in names

A backslash escapes a bracket. Before a number, it makes the number a name instead of an index.

```sh
bloodrush POST :8080/items 'a\[b\]=1' 'years[\2024]=yes'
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

A path that is not valid, or that uses an array as an object, is reported with its position, and no request is sent. The highest index of an array is 999,999, and paths can be nested 100 levels deep.

## Raw bodies

A body can also come from `--raw`, a file or standard input. `Content-Type` is `application/json` unless you set another one, and for a file it follows the extension.

```sh
bloodrush POST :8080/users --raw '{"name": "Ada"}'
bloodrush POST :8080/users @user.json
echo '{"name": "Ada"}' | bloodrush POST :8080/users
```

A raw body cannot be combined with fields. [Scripting](scripting) describes when Bloodrush reads standard input.
