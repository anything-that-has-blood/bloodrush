# Bloodrush

Bloodrush is an HTTP client and load generator for the terminal, written in [Blood](https://blood-lang.org).

Send a request:

```sh
bloodrush POST :8080/users name=Ada age:=36
```

Repeat the same request under load and get a latency report:

```sh
bloodrush load -z 30s -c 100 POST :8080/users name=Ada age:=36
```

## Install

For Linux on x86-64 and arm64, and macOS on Apple silicon:

```sh
curl -fsSL https://github.com/anything-that-has-blood/bloodrush/releases/latest/download/install.sh | sh
```

## Documentation

**[Quick start](https://anything-that-has-blood.github.io/bloodrush/quick-start)** · [Options](https://anything-that-has-blood.github.io/bloodrush/options) · [Coming from HTTPie](https://anything-that-has-blood.github.io/bloodrush/from-httpie) · [Coming from oha](https://anything-that-has-blood.github.io/bloodrush/from-oha)

The pages are in [`docs/`](docs), and [`site/`](site) builds the website from them:

```sh
blood run rush.site.main -- /bloodrush
```

## License

MIT, see [LICENSE](LICENSE).
