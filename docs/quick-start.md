title: Quick start
lead: Send a request, add data to it, and run the same request as a load test.

## Send a request

Give `bloodrush` a URL. Without a scheme it uses `http://`, and without data it sends a `GET` request.

```sh
bloodrush https://example.com
```

In a terminal, Bloodrush prints the response headers and the body, with colors and formatted JSON. When the output goes to a file or a pipe, it prints only the body, unchanged.

A URL that starts with a colon means `localhost`:

```sh
bloodrush :8080/users
```

## Send JSON

Add fields after the URL. `=` makes a string and `:=` takes any JSON value. A request with fields is sent as `POST` with a JSON body.

```sh
bloodrush :8080/users name=Ada age:=36
```

The body of this request is `{"name": "Ada", "age": 36}`, and its `Content-Type` is `application/json`. [Request items](request-items) lists all separators.

## Choose the method

Write the method before the URL:

```sh
bloodrush DELETE :8080/users/7
bloodrush PATCH :8080/users/7 name=Grace
```

## Look at a request before you send it

`--offline` builds the request and prints it without opening a connection:

```sh
bloodrush --offline POST :8080/users name=Ada X-Team:core
```

## Run a load test

Put `load` in front of the same arguments. Bloodrush repeats the request, by default 200 times over 50 connections, and reports throughput, latency and status codes.

```sh
bloodrush load POST :8080/users name=Ada age:=36
```

`-n` sets the number of requests, `-c` the number of connections, and `-z` runs for a duration instead:

```sh
bloodrush load -z 30s -c 100 POST :8080/users name=Ada age:=36
```

> Run load tests only against servers that you operate or have permission to test.

## Next steps

- [Request items](request-items) for headers, query parameters, fields and files
- [Authentication](authentication) for Basic, Digest and Bearer credentials
- [First load test](first-load-test) for how to choose the options of a load test
