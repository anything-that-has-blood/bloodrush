title: Offline mode
lead: `--offline` builds a request and prints it without opening a connection.

```sh
bloodrush --offline POST :8080/users name=Ada age:=36
```

The output has the headers and the body as they would be sent. Use it to check quoting and nested JSON, or to look at a request before a [load test](first-load-test) repeats it.

## Print a part

`--print=B` prints only the body, for example to a file:

```sh
bloodrush --offline --print=B POST :8080/users name=Ada 'tags[]=admin' \
  > user.json
```

## Files and standard input

Offline mode reads files and standard input as usual, because they are part of the request. Sessions are read as well. Nothing needs the network, so host names are not resolved and a Digest challenge cannot be answered.
