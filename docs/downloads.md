title: Downloads and streaming
lead: `--download` saves the response body to a file and shows the progress on standard error.

```sh
bloodrush --download https://example.com/archive.tar.gz
```

`-d` is the short form. A download follows redirects, and fails with the [exit status](scripting) of an error response.

## File name

The name comes from the `Content-Disposition` header, or else from the URL. A file that already exists is not overwritten; the new one gets a number, such as `archive.tar.gz-1`. `--output`, or `-o`, sets the name.

```sh
bloodrush --download --output=backup.tar.gz \
  https://example.com/archive.tar.gz
```

Without `--download`, `--output` writes what would have been printed to the file.

## Resume a download

`--continue`, or `-c`, requests only what is missing from a partial file. It needs `--output`, and a server that supports range requests. If the server sends the whole file instead, the download starts again.

```sh
bloodrush --download --continue --output=backup.tar.gz \
  https://example.com/archive.tar.gz
```

> If the file on the server changed but kept its size, Bloodrush does not notice, and the result mixes both versions. Check important downloads against a checksum.

## Stream a response

`--stream`, or `-S`, prints each part of the body when it arrives, instead of waiting for the end. Use it for logs. `text/event-stream` is streamed without the option.

```sh
bloodrush --stream :8080/events
```

Bodies with Brotli or deflate encoding are printed only when they are complete, also with `--stream`. Bloodrush does not ask for Brotli by default; to avoid deflate too, send `Accept-Encoding:gzip`.
