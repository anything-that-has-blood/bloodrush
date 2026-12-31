title: Authentication
lead: `--auth` adds credentials to a request, with the Basic scheme unless `--auth-type` selects another one.

```sh
bloodrush --auth ada:secret :8080/account
```

`-a` is short for `--auth`, and `-A` for `--auth-type`.

## Basic

Basic is the default. If you leave out the password, Bloodrush asks for it on the terminal without showing it, so that it does not end up in the history of your shell.

```sh
bloodrush -a ada :8080/account
```

## Digest

Digest answers a challenge of the server. Bloodrush sends the request without credentials first, and repeats it with the response to the challenge.

```sh
bloodrush -A digest -a ada:secret :8080/account
```

## Bearer

The value of `--auth` is the token:

```sh
bloodrush -A bearer -a "$TOKEN" https://api.example.com/account
```

## Credentials in the URL

A user name and password in the URL are sent as Basic credentials. `--auth` takes precedence.

```sh
bloodrush http://ada:secret@localhost:8080/account
```

> Arguments are visible to other processes of the same machine while the program runs. In shared environments, let Bloodrush ask for the password.
