title: Authentication
lead: `--auth` adds credentials to a request, with the Basic scheme unless `--auth-type` selects another one.

```sh
bloodrush --auth ada:secret :8080/account
```

`-a` is short for `--auth`, and `-A` for `--auth-type`.

## Basic

Basic is the default. The first colon separates the user name from the password. A user name without a colon is an error, and `ada:` sends an empty password.

```sh
bloodrush --auth=ada: :8080/account
```

## Digest

Digest answers a challenge of the server. Bloodrush sends the request without credentials first, and repeats it with the response to the challenge. The algorithms are MD5 and SHA-256.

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

> Bloodrush does not ask for a password. Arguments are visible to other processes of the same machine and stay in the history of the shell, so take a password from an environment variable instead of typing it.
