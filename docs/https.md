title: HTTPS
lead: Bloodrush speaks TLS 1.3 only, and verifies the certificate and the host name of the server by default.

```sh
bloodrush https://example.com
```

`--default-scheme=https` uses HTTPS for URLs without a scheme.

## TLS implementation

Bloodrush uses the TLS implementation of Blood's own `tls` package. It is written in Blood, and it has not had an independent security audit. Consider this before you send credentials or personal data over untrusted networks with it.

## TLS 1.3 only

A server that offers only TLS 1.2 or older cannot be reached. The error says that the server does not offer TLS 1.3. Bloodrush never falls back to an older version or to plain HTTP.

## Load tests

`bloodrush load` measures HTTPS servers with the same rules: TLS 1.3 only, and certificates are always verified. It uses HTTP/1.1.

```sh
bloodrush load -z 10s -c 50 --verify=ca.pem https://localhost:8443
```

Before the test, one connection checks the server. If the certificate is not valid or the server does not offer TLS 1.3, the test does not start. Each connection does its own handshake, without session resumption. The time of the handshake is part of the connection time. [Limits](load-limits) lists what is not supported.

## HTTP/2

`--http2` offers HTTP/2 to the server during the TLS handshake, and the server chooses between HTTP/2 and HTTP/1.1. Without the option, Bloodrush uses HTTP/1.1.

```sh
bloodrush --http2 https://example.com
```

Plain HTTP has no such negotiation. There, `--http2` sends HTTP/2 from the first byte (prior knowledge), and the request fails if the server does not support it.

## Use another certificate authority

`--verify` with a path trusts the certificates in that PEM file, for example those of an internal authority. The file replaces the certificate authorities of the system for this request.

```sh
bloodrush --verify=ca.pem https://intranet.example.com
```

The check itself cannot be turned off. With an `https://` URL, `--verify=no` and `--insecure` fail with an error, and no request is sent.

## Self-signed certificates

A server with a self-signed certificate works if you pass that certificate to `--verify`, and if it is not marked as a certificate authority. By default, `openssl req -x509` creates an authority (`CA:TRUE`), and Bloodrush refuses such a certificate for a server. For a local server, write this configuration to `localhost.cnf`:

```text
[req]
distinguished_name = name
x509_extensions = server
prompt = no

[name]
CN = localhost

[server]
subjectAltName = DNS:localhost, IP:127.0.0.1
basicConstraints = critical, CA:FALSE
```

Create the key and the certificate with it, and start your server with both:

```text
openssl req -x509 -newkey rsa:2048 -nodes -days 365 \
  -config localhost.cnf -keyout key.pem -out cert.pem
```

Then trust the certificate for a request:

```sh
bloodrush --verify=cert.pem https://localhost:8443
```

## Client certificates

Client certificates are not supported. `--cert`, `--cert-key` and `--ssl` are refused.
