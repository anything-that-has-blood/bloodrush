title: Forms and uploads
lead: `--form` sends fields as an HTML form does, and uploads files with `multipart/form-data`.

## Send a form

`--form`, or `-f`, encodes the fields as `application/x-www-form-urlencoded`:

```sh
bloodrush --form POST :8080/login user=ada password=secret
```

`:=` accepts strings, numbers and booleans in a form, and also with `--multipart`. `null`, objects and arrays have no form encoding and are refused.

## Upload files

`name@path` adds a file. A form with at least one file is sent as `multipart/form-data`.

```sh
bloodrush --form POST :8080/users/7/photo caption='In the lab' photo@ada.png
```

The part gets the name of the file and a content type that is derived from its extension. Set another type after a semicolon:

```sh
bloodrush --form POST :8080/import \
  'data@export.bin;type=application/x-ndjson'
```

## Multipart without files

`--multipart` uses `multipart/form-data` even if there is no file:

```sh
bloodrush --multipart POST :8080/messages subject=Hello text=World
```

The boundary is random. `--boundary` sets it, which is useful when a test compares the exact body.

```sh
bloodrush --multipart --boundary=part POST :8080/messages subject=Hello
```

## Compress the body

`--compress`, or `-x`, compresses the body with deflate and sets `Content-Encoding`. It is skipped if the result would be larger; give the option twice to compress anyway. It cannot be combined with file uploads, `--multipart` or `--chunked`.

```sh
bloodrush --compress POST :8080/import @export.json
```
