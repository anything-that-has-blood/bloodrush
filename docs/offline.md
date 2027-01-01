title: Offline mode
lead: `--offline` prints a request without sending it.

```sh
bloodrush --offline POST :8080/users name=Ada 'address[city]=Rome'
```

```http
POST /users HTTP/1.1
Host: localhost:8080
User-Agent: bloodrush/0.7.0
Accept-Encoding: gzip, deflate
Accept: application/json, */*;q=0.5
Connection: keep-alive
Content-Type: application/json
Content-Length: 40

{
    "name": "Ada",
    "address": {
        "city": "Rome"
    }
}
```

Use it to check quotes and nested JSON, or to look at a request before a [load test](first-load-test) repeats it. In a pipe or a file, the body is not indented; it has exactly the bytes that would be sent.

To get the request as a curl command instead, use [`--curl`](curl#print-a-curl-command).

## Only the body

`--print=B` prints the body alone, for example to write a file:

```sh
bloodrush --offline --print=B POST :8080/users name=Ada 'tags[]=admin' > user.json
```

`user.json` then contains `{"name":"Ada","tags":["admin"]}`.

## What still happens

Bloodrush reads files, standard input and [sessions](sessions), because they are part of the request. It opens no connection and does not look up the host name. A Digest login needs a response of the server, so the printed request is the first one, without credentials. An [AWS signature](authentication#aws-signatures) is made for the moment of printing.
