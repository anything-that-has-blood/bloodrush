title: HTTPS
lead: Bloodrush speaks TLS 1.3 only, and verifies the certificate and the host name of the server by default.

```sh
bloodrush https://example.com
```

`--default-scheme=https` uses HTTPS for URLs without a scheme.

## TLS implementation

Bloodrush uses the TLS implementation of Blood's own `tls` package. It is written in Blood, and it has not had an independent security audit. Consider this before you send credentials or personal data over untrusted networks with it.

## TLS 1.3 only

A server that supports TLS 1.2 or older only cannot be reached. The request fails with a message that names the reason, and Bloodrush never falls back to an older version or to plain HTTP.

## Load tests

`bloodrush load` does not support HTTPS. [Limits](load-limits) lists what it refuses.

## Use another certificate authority

`--verify` with a path trusts the certificates in that PEM file, for example those of an internal authority:

```sh
bloodrush --verify=ca.pem https://intranet.example.com
```

## Turn verification off

`--verify=no`, or `--insecure`, accepts any certificate. The connection is encrypted, but anybody in its path can impersonate the server, so use it only for development.

```sh
bloodrush --verify=no https://localhost:8443
```

## Client certificates

Client certificates are not supported. `--cert`, `--cert-key` and `--ssl` are refused.
