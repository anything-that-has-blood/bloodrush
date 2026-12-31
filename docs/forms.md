title: Forms and uploads
lead: `--form` sends fields as an HTML form does, and uploads files.

## Send a form

Add `--form`, or `-f`:

```sh
bloodrush --form POST :8080/login user=ada password='top secret'
```

```http
POST /login HTTP/1.1
Content-Type: application/x-www-form-urlencoded; charset=utf-8
Content-Length: 28

user=ada&password=top+secret
```

`:=` works for strings, numbers and booleans. A form cannot contain `null`, objects or arrays, so Bloodrush refuses them.

## Upload a file

`name@path` adds a file to the form:

```sh
bloodrush --form POST :8080/users/7/photo caption='In the lab' photo@ada.png
```

A form with a file is sent as `multipart/form-data`, with one part for each field:

```http
POST /users/7/photo HTTP/1.1
Content-Type: multipart/form-data; boundary=part
Content-Length: 190

--part
Content-Disposition: form-data; name="caption"

In the lab
--part
Content-Disposition: form-data; name="photo"; filename="ada.png"
Content-Type: image/png

(the bytes of ada.png)
--part--
```

The content type of a part comes from the extension of the file. Set another one after a semicolon:

```sh
bloodrush --form POST :8080/import \
  'data@export.bin;type=application/x-ndjson'
```

`caption=@notes.txt`, with `=`, does not upload the file. It sends the text of the file as a normal field.

## Multipart without a file

`--multipart` uses `multipart/form-data` also if there is no file:

```sh
bloodrush --multipart POST :8080/messages subject=Hello text=World
```

The boundary between the parts is random. `--boundary` sets it, for example for a test that compares the exact body. The request above was made with `--boundary=part`.

## Compress the body

`--compress`, or `-x`, compresses the body with deflate and sets `Content-Encoding: deflate`:

```sh
bloodrush --compress POST :8080/import @export.json
```

A body that would get larger is sent as it is; `-xx` compresses it anyway. `--compress` cannot be combined with uploads, `--multipart` or `--chunked`.
