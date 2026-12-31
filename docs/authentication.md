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

Digest answers a challenge of the server. Bloodrush sends the request without credentials first, and repeats it with the response to the challenge. The algorithms are MD5 and SHA-256. `qop=auth-int`, which also signs the body, is not supported.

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

## Credentials from .netrc

If a request has no credentials, Bloodrush looks for the host in `~/.netrc`, or in the file that the environment variable `NETRC` names. The entry `default` applies to all other hosts. The credentials are sent with the Basic scheme and are never saved in a [session](sessions).

```text
machine api.example.com
  login ada
  password secret
```

`--auth`, credentials in the URL and an `Authorization` header take precedence. `bloodrush load` does not read the file.

> Bloodrush does not ask for a password. Arguments are visible to other processes of the same machine and stay in the history of the shell, so take a password from an environment variable instead of typing it.
