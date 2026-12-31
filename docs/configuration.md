title: Configuration
lead: `config.json` holds options that are added to every command.

## Location

The configuration directory is `$XDG_CONFIG_HOME/bloodrush`, or `~/.config/bloodrush` if the variable is not set. `BLOODRUSH_CONFIG_DIR` sets another one.

## Default options

`default_options` is a list of arguments. They come before those of the command line, which therefore take precedence. `bloodrush load` ignores those that apply only to a single request.

```json
{
    "default_options": ["--pretty=format", "--timeout=10"]
}
```

## Undo an option

`--no-` in front of a name restores the default of Bloodrush for one command:

```sh
bloodrush --no-timeout :8080/slow
```
