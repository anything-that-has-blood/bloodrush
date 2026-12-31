# Terminal output on the homepage

`request.txt` was recorded from version 0.2.0, and `offline.txt` and `load.txt` from version 0.3.0, against `tests/fixture` on port 8080. `load.txt` is the slowest of three runs on a busy Apple M4 Pro: it shows the format and is not a benchmark.

To record them again, run the real program against a local server and keep the colour sequences:

```sh
bloodrush --pretty=all --print=hb POST :8080/users name=Ada age:=36 > site/samples/request.txt
bloodrush load -n 2000 -c 50 POST :8080/users name=Ada age:=36 > site/samples/load.txt
bloodrush --pretty=all --offline PUT :8080/users/7 name=Ada X-Team:core > site/samples/offline.txt
```

Keep the summary, the rows for 50%, 90%, 99% and 99.9%, and the status codes of `load.txt`. Then change the caption below it in `site/theme/home.html` to name the machine and the server.

## The live view

`docs/live.svg` is a recorded test against `tests/fixture`. To record it again on macOS:

```sh
script -q capture /bin/sh -c "stty cols 100 rows 28; bloodrush load --fps 5 -z 12s -c 50 :8080/users"
blood run rush.site.main -- record capture 100 28 5 docs/live.svg
```
