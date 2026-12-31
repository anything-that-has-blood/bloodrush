# Terminal output on the homepage

`request.txt`, `load.txt` and `offline.txt` are written by hand. They are examples, not measurements, and the homepage says so.

To replace them, record the real program against a local server and keep the colour sequences:

```sh
bloodrush --pretty=all --print=hb POST :8080/users name=Ada age:=36 > site/samples/request.txt
bloodrush load -n 2000 -c 50 POST :8080/users name=Ada age:=36 > site/samples/load.txt
bloodrush --pretty=all --offline PUT :8080/users/7 name=Ada X-Team:core > site/samples/offline.txt
```

Keep the summary, the rows for 50%, 90%, 99% and 99.9%, and the status codes of `load.txt`. Then change the caption below it in `site/theme/home.html` to name the machine and the server.
