title: Request items
lead: Request items are the arguments after the URL. The separator decides whether an item becomes a header, a query parameter, a body field or a file.

`bloodrush` and `bloodrush load` accept the same items.

```sh
bloodrush PUT :8080/users/7 X-Team:core notify==true name=Ada age:=36
```

## Separators

| Item | Becomes | Example |
|---|---|---|
| `Name:Value` | Header | `X-Team:core` |
| `name==value` | Query parameter | `page==2` |
| `field=value` | Body field with a string | `name=Ada` |
| `field:=json` | Body field with a JSON value | `age:=36` |
| `field@path` | Uploaded file, with `--form` or `--multipart` | `photo@ada.png` |
| `@path` | The whole body, read from a file | `@user.json` |

Bloodrush uses the first separator that it finds in the item. If two begin at the same place, the longer one wins, so `a:=1` is a JSON field and not a header.

## Values from files

Add `@` to a separator to read the value from a file:

| Item | Reads |
|---|---|
| `Name:@path` | A header value |
| `name==@path` | A query parameter |
| `field=@path` | A string field |
| `field:=@path` | A JSON field |

```sh
bloodrush POST :8080/posts title=Notes body=@notes.txt meta:=@meta.json
```

## Escape a separator

A backslash before a separator makes it part of the name. Quote the item, so that the shell does not remove the backslash.

```sh
bloodrush :8080/events 'time\:zone=UTC'
```

This sends the field `time:zone`.

## Names that begin with a dash

Put `--` before the items if one of them begins with a dash. Everything after `--` is read as an item, not as an option.

```sh
bloodrush POST :8080/flags -- -verbose=yes
```

## Shell quoting

Quote values with spaces, and items with characters that the shell expands. zsh treats square brackets and `?` as patterns.

```sh
bloodrush ':8080/search?limit=5' q=='heart rate' 'filter[city]=Rome'
```
