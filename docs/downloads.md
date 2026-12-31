title: Downloads and streaming
lead: `--download` saves the response body to a file and shows the progress.

```sh
bloodrush --download https://example.com/archive.tar.gz
```

This writes `archive.tar.gz` into the current folder. `-d` is the short form. A download follows redirects, and fails with the [exit status](scripting) of an error response.

## File name

The name comes from the `Content-Disposition` header, or else from the URL. If the file exists, the new one gets a number, such as `archive.tar.gz-1`. `--output`, or `-o`, sets the name:

```sh
bloodrush --download --output=backup.tar.gz \
  https://example.com/archive.tar.gz
```

Without `--download`, `--output` writes to the file what Bloodrush would have printed.

## Resume a download

`--continue`, or `-c`, requests only the part that is missing from the file. It needs `--output`.

```sh
bloodrush --download --continue --output=backup.tar.gz \
  https://example.com/archive.tar.gz
```

If the server sends the whole file instead of a part, the download starts again. After any other response, such as an error, the download fails and the file stays as it is.

> If the file on the server changed but kept its size, Bloodrush does not notice, and the result mixes both versions. Check important downloads against a checksum.

## Stream a response

`--stream`, or `-S`, prints each part of the body when it arrives, instead of waiting for the end. Use it for logs and long responses.

```sh
bloodrush --stream :8080/logs
```

Server-sent events, `text/event-stream`, are always streamed:

```sh
bloodrush :8080/events
```

```text
event: hello
id: 1
data: {
    "n": 1
}
```

Bodies with Brotli or deflate encoding are printed only when they are complete. If a server uses deflate, ask for gzip with `Accept-Encoding:gzip`.
