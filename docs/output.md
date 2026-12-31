title: Output and formatting
lead: In a terminal, Bloodrush prints the response headers and the formatted body in color. In a pipe or a file, it prints the body unchanged.

## Choose what is printed

`--print`, or `-p`, takes any combination of these letters:

| Letter | Prints |
|---|---|
| `H` | Request headers |
| `B` | Request body |
| `h` | Response headers |
| `b` | Response body |
| `m` | Metadata of the response, such as the time it took |

```sh
bloodrush --print=Hh :8080/users
```

These options are short forms:

| Option | Same as |
|---|---|
| `--headers`, `-h` | `--print=h` |
| `--body`, `-b` | `--print=b` |
| `--meta`, `-m` | `--print=m` |
| `--verbose`, `-v` | `--print=HBhb`, and shows redirects |
| `-vv` | `--print=HBhbm` |

The default is `hb` in a terminal, `b` when the output is redirected, and `HB` with `--offline`.

## Colors and formatting

`--pretty` sets how the output is processed:

| Value | Result |
|---|---|
| `all` | Colors and formatting, the default in a terminal |
| `colors` | Colors only |
| `format` | Formatting only |
| `none` | Neither, the default when the output is redirected |

Formatting indents JSON by four spaces. Headers and JSON keys keep the order in which the server sent them, and numbers keep their text: `1.10` stays `1.10`.

```sh
bloodrush --pretty=format :8080/users > users.json
```

If the environment variable `NO_COLOR` is set to any text, no colors are printed.

## Quiet

`--quiet`, or `-q`, prints nothing except errors and warnings. Given twice, it hides warnings too. The exit status still reports [the result](scripting).

```sh
bloodrush --quiet --check-status :8080/health
```

## Binary data and control characters

A binary body is not written to a terminal. Bloodrush prints a notice instead, and you can save it with [`--download`](downloads) or a redirection. A body that is formatted or shown in a terminal can have at most 1 GiB. Control characters in headers and text are escaped, so that a response cannot change the state of your terminal.
