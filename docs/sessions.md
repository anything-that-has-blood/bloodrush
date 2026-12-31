title: Sessions
lead: A session keeps headers, cookies and credentials, and sends them again with the next request to the same host.

Log in with a session. The name, here `ada`, is yours to choose:

```sh
bloodrush --session=ada POST :8080/login user=ada password=secret
```

The server sets a cookie, and Bloodrush stores it:

```http
HTTP/1.1 200 OK
Content-Type: application/json
Set-Cookie: session=k3x9; Path=/; HttpOnly
```

The next request with the same session sends the cookie:

```sh
bloodrush --session=ada :8080/account
```

```http
GET /account HTTP/1.1
Cookie: session=k3x9
```

Headers and `--auth` are kept in the same way:

```sh
bloodrush --session=ada -a ada:secret :8080/account X-Team:core
```

From now on, requests with `--session=ada` have these credentials and the header `X-Team: core`.

## Where sessions are stored

A name has letters, digits, `.`, `_` and `-`. Each host and port has its own sessions: `ada` on `localhost:8080` and `ada` on `api.example.com` are different. The files are in the folder `sessions` of the [configuration folder](configuration).

A value with a slash is the path of a file. Such a session is sent to every host.

```sh
bloodrush --session=./ada.json :8080/account
```

## Use a session without changing it

`--session-read-only` sends what is stored and does not update the file. If the session does not exist yet, it is created once.

```sh
bloodrush --session-read-only=ada :8080/account
```

## Sessions of HTTPie

The files have the same layout as those of HTTPie. Give the path of an HTTPie session, or copy it into the `sessions` folder.

## What is not stored

Headers that belong to one request only are not stored: those that begin with `Content-` or `If-`.

> Session files contain credentials and cookies in plain text. Bloodrush creates them so that only your user can read them. To keep a password encrypted, use the [vault](secrets) of a project.
