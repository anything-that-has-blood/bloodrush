# Working on Bloodrush

These are instructions for changing Bloodrush. To use it, run `bloodrush help agents`.

Bloodrush is an HTTP client and load generator, written only in [Blood](https://blood-lang.org). Do not add tools, tests or build steps in another language, except the shell scripts in `scripts/`. `scripts/install_blood.sh` installs the version of Blood that CI uses.

## Folders

| Folder | Content |
|---|---|
| `app` | The program: reads the command line, calls the packages, prints |
| `packages/core` | Shared types, without input or output |
| `packages/cli` | Command line to plan, help texts, conversion from and to curl |
| `packages/client` | One HTTP exchange: sockets, TLS, proxies, HTTP/1.1, HTTP/2 |
| `packages/render` | Output of requests, responses and JSON |
| `packages/load` | The load generator and its reports |
| `packages/project` | `bloodrush.toml` and what tests expect |
| `packages/store` | Sessions, configuration, `.netrc`, downloads |
| `packages/vault` | Secrets and tokens, encrypted |
| `tests` | The test server and the end-to-end tests |
| `docs`, `site` | The documentation, and the program that builds the website |

## Checks

Run all of them before a commit:

```sh
blood check
blood lint
blood test
blood build bloodrush.main --release --opt=z --lto=full -o /tmp/bloodrush
blood build fixture.main -o /tmp/fixture
blood build e2e.main -o /tmp/e2e
/tmp/e2e /tmp/bloodrush /tmp/fixture tests/e2e/httpie.txt
blood run rush.site.main -- /bloodrush/
```

A text as the last argument of `e2e` runs only the cases whose name contains it. After you change the dependencies of a package, run `blood pkg lock`.

## Rules

- A saved request is a command line. Do not add scripts, expressions or a second syntax for requests.
- A package declares what it may do in `caps`. Do not add a capability for convenience.
- No message, test or log may show a secret or a token.
- In tests, set `BLOODRUSH_VAULT_KEY=file` and `BLOODRUSH_CONFIG_DIR` to a temporary folder, so that they never use the real keychain or configuration. Send load only to a server on `127.0.0.1` that the test started.
- A new option needs its help text, a line in `docs/options.md` or `docs/load-options.md`, and an end-to-end test. If an agent has to know it, add it to `packages/cli/agents.blood`, which is also a page of the website.
- The website build fails if a command in the documentation does not parse.
- Documentation shows the command first, then what it does. Use standard terms and short sentences.
