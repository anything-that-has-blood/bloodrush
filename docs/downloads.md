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

`--continue`, or `-c`, requests only what is missing from a partial file. It needs `--output`, and a server that supports range requests.

```sh
bloodrush --download --continue --output=backup.tar.gz \
  https://example.com/archive.tar.gz
```

## Stream a response

`--stream`, or `-S`, prints each part of the body when it arrives, instead of waiting for the end. Use it for event streams and logs.

```sh
bloodrush --stream :8080/events
```
