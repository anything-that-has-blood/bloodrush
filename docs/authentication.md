title: Authentication
lead: `--auth` sends a user name and a password, or a token.

```sh
bloodrush --auth ada:secret :8080/account
```

```http
GET /account HTTP/1.1
Authorization: Basic YWRhOnNlY3JldA==
```

`-a` is short for `--auth`. This is the Basic scheme; `--auth-type`, or `-A`, selects another one.

## Tokens

With `-A bearer`, the value of `--auth` is the token:

```sh
bloodrush -A bearer -a "$TOKEN" :8080/account
```

```http
GET /account HTTP/1.1
Authorization: Bearer 9f2c71d4e8
```

Bloodrush can also get the token itself and renew it when it expires. See [Tokens that refresh](tokens).

## Basic

The first colon separates the user name from the password. For an empty password, end with the colon:

```sh
bloodrush -a ada: :8080/account
```

A user name and password in the URL are sent in the same way. `--auth` has precedence.

```sh
bloodrush http://ada:secret@localhost:8080/account
```

## Digest

```sh
bloodrush -A digest -a ada:secret :8080/account
```

Bloodrush first sends the request without credentials. The server refuses it with `401` and a random value, and Bloodrush repeats the request with a hash of that value and the password. `-v` shows both requests. MD5 and SHA-256 are supported; `qop=auth-int`, which also signs the body, is not.

In a [load test](first-load-test), each connection asks once and then signs its requests with the same random value. The refused request does not count as a response, and its time is part of the latency.

## Passwords from .netrc

If a request has no credentials, Bloodrush looks for the host in `~/.netrc`:

```text
machine api.example.com
  login ada
  password secret
```

This request is then sent with the user `ada`:

```sh
bloodrush https://api.example.com/account
```

An entry `default` is for all other hosts. The environment variable `NETRC` sets the path of another file. `--auth`, credentials in the URL and an `Authorization` header have precedence, and `--ignore-netrc` turns this off. The credentials are not saved in a [session](sessions), and `bloodrush load` does not read the file.

## Keep passwords out of the command

Other processes on the same machine can see the arguments of a command, and the shell keeps them in its history. Take the password from an environment variable, as with `"$TOKEN"` above, or keep it in the [vault](secrets) of a project.
