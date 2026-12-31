title: Sessions
lead: A session stores headers, credentials and cookies in a file, and sends them again with later requests to the same host.

```sh
bloodrush --session=ada -a ada:secret :8080/account X-Team:core
bloodrush --session=ada :8080/account
```

The second request has the same credentials and the same `X-Team` header, and any cookie that the server set.

## Named sessions

A name belongs to a host, so `ada` on `localhost:8080` and `ada` on `api.example.com` are different sessions. The files are in the [configuration directory](configuration), under `sessions`.

## Sessions in a file

A value with a slash is the path of a file. Such a session can be used with every host.

```sh
bloodrush --session=./ada.json :8080/account
```

## Read a session without changing it

`--session-read-only` sends what is stored and leaves the file as it is:

```sh
bloodrush --session-read-only=ada :8080/account
```

## What is not stored

Headers that describe one body, `Content-*`, and conditional headers, `If-*`, are not stored.

> Session files contain credentials and cookies in plain text. Bloodrush creates them so that only your user can read them.
