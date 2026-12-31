title: Installation
lead: Bloodrush is a single static executable for Linux on x86-64 and arm64. There is also a build for macOS on Apple silicon.

## Install a release

The install script downloads the latest release for your platform and puts `bloodrush` into `~/.local/bin`.

```sh
curl -fsSL https://github.com/anything-that-has-blood/bloodrush/releases/latest/download/install.sh | sh
```

Check that it is on your `PATH`:

```sh
bloodrush --version
```

If the shell does not find the command, add `~/.local/bin` to the `PATH` in your shell profile.

## Build from source

Building needs Blood 0.0.28. The workspace pins this version, and `blood` offers to download it if you have another one.

```sh
git clone https://github.com/anything-that-has-blood/bloodrush
cd bloodrush
blood pkg fetch
blood build bloodrush.main -o bloodrush
```

## Uninstall

Delete the executable. Sessions and the configuration file are in a directory of their own, which [Configuration](configuration) describes.

```sh
rm ~/.local/bin/bloodrush
```
