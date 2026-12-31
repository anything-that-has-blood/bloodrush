title: Redirects
lead: Bloodrush prints a redirect as it is. `--follow` requests the new location instead, up to 30 times.

```sh
bloodrush --follow http://example.com/old
```

`-F` is the short form.

## Limit the number

`--max-redirects` sets the limit. When it is exceeded, Bloodrush exits with status 6.

```sh
bloodrush --follow --max-redirects=5 http://example.com/old
```

## Show each step

By default only the last response is printed. `--all` prints the redirects as well.

```sh
bloodrush --follow --all http://example.com/old
```

## Method and body

After `301` and `302`, a `POST` becomes a `GET` without a body. `303` turns every method except `HEAD` into `GET`. `307` and `308` repeat the request with its method and body.

At another scheme, host or port, the request goes without credentials and cookies. Cookies that a redirect sets are sent in the following requests to which they apply, also without a session. A redirect from HTTPS to HTTP is not followed, and Bloodrush prints a warning.
