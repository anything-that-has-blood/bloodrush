title: Quick start
lead: Send a request, add data to it, and run the same request as a load test.

The samples use an API for users at `localhost:8080`. Replace the address by one of your own.

## Send a request

Give `bloodrush` a URL. `:8080` is short for `http://localhost:8080`.

```sh
bloodrush :8080/users/7
```

It prints the response headers and the body:

```http
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 30

{
    "id": 7,
    "name": "Ada",
    "age": 36
}
```

In a terminal, the output has colors and the JSON is formatted. In a file or a pipe, it is only the body, exactly as the server sent it.

For HTTPS, write the scheme:

```sh
bloodrush https://example.com
```

## Send JSON

Write fields after the URL. `=` makes a string, and `:=` a number or any other JSON value.

```sh
bloodrush POST :8080/users name=Ada age:=36
```

The request has this body, and the header `Content-Type: application/json`:

```json
{
    "name": "Ada",
    "age": 36
}
```

The server responds:

```http
HTTP/1.1 201 Created
Content-Type: application/json
Location: /users/7
Content-Length: 30

{
    "id": 7,
    "name": "Ada",
    "age": 36
}
```

## Add headers and URL parameters

`:` makes a header, and `==` a URL parameter:

```sh
bloodrush :8080/users X-Team:core page==2
```

```http
GET /users?page=2 HTTP/1.1
X-Team: core
```

[Headers, parameters and data](request-data) lists all forms.

## Look at a request before you send it

`--offline` prints the request and sends nothing:

```sh
bloodrush --offline DELETE :8080/users/7 X-Team:core
```

```http
DELETE /users/7 HTTP/1.1
Host: localhost:8080
User-Agent: bloodrush/0.7.0
Accept-Encoding: gzip, deflate
Accept: */*
Connection: keep-alive
X-Team: core
```

`--verbose`, or `-v`, sends the request and prints both the request and the response.

## Run a load test

Put `load` before the same arguments. Here Bloodrush sends the request 2000 times over 50 connections:

```sh
bloodrush load -n 2000 -c 50 POST :8080/users name=Ada age:=36
```

The report has the throughput, the latency and the status codes. [First load test](first-load-test) shows one and explains the options.

> Run load tests only against servers that you operate or have permission to test.

## Next steps

- [Authentication](authentication) for passwords and tokens
- [Print one value](output#print-one-value) of a JSON response, for scripts
- [Saved requests](saved-requests) to give your requests names and keep them with your code
