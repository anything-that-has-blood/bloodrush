title: Configuration
lead: Set options for every command in `config.json`, and change where Bloodrush stores its files.

## Default options

Write the options into `~/.config/bloodrush/config.json`:

```json
{
    "default_options": ["--pretty=format", "--timeout=10"]
}
```

Now every request has these two options. Options on the command line have precedence. `bloodrush load` ignores those that apply only to a single request.

## Undo an option

`--no-` in front of a name restores the default of Bloodrush for one command:

```sh
bloodrush --no-timeout :8080/slow
```

## Files

The configuration folder is `~/.config/bloodrush`, or `$XDG_CONFIG_HOME/bloodrush` if that variable is set.

| File | Content |
|---|---|
| `config.json` | The default options |
| `sessions/` | [Sessions](sessions) |
| `vault.json` | The encrypted [secrets](secrets) and tokens |
| `vault.key` | The key of the vault, if it is not in a keychain |

Options for one project belong in its [`bloodrush.toml`](saved-requests).

## Environment variables

| Variable | Meaning |
|---|---|
| `BLOODRUSH_CONFIG_DIR` | Another configuration folder, as an absolute path |
| `BLOODRUSH_ENV` | The [environment](environments) for `run` and `test`, unless `--env` names one |
| `BLOODRUSH_SECRET_NAME` | The value of the secret `name`, [instead of the vault](secrets#secrets-in-ci) |
| `BLOODRUSH_VAULT_KEY` | `file` keeps the key of the vault in `vault.key` |
| `NO_COLOR` | Any text turns [colors](output#colors-and-formatting) off |
| `NETRC` | The path of the [`.netrc` file](authentication#passwords-from-netrc) |
| `http_proxy`, `https_proxy`, `all_proxy`, `no_proxy` | [Proxies](proxies#proxies-from-the-environment) |
