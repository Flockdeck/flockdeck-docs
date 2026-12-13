# Deploying the relay

The relay is one Go program, `flockdeck-relay`, run as `flockdeck-relay
serve` with flags (or the matching environment variables; see
[Configuration](configuration.html)). Every deployment needs `-public-url`,
the address desktops and devices use, and `-ide-client-origin`, the origin of
your browser client (see [Connecting desktops](connecting-desktops.html)).

## As a binary

The relay's source is in a private repository, so there is no public download
or `go install` for it. A licensed company is given a kit for running it: the
image, a Helm chart, and the upgrade and security guides. With a checkout and
a Go toolchain of the version in `go.mod`, one command builds it:

```
go build -trimpath -o flockdeck-relay ./cmd/flockdeck-relay
```

Run the binary under whatever process supervisor your platform uses (systemd,
a container orchestrator's restart policy). The relay doesn't daemonize.

## As a container

A licensed company is given a built image, `ghcr.io/flockdeck/flockdeck-relay`,
in a private registry; pulling it needs the pull token issued with the
licence. With a checkout, `docker build -t flockdeck-relay .` builds the same
image.

The image's command is `serve -data /data -addr :8080`. `-public-url` and
`-ide-client-origin` have no default, so give them at run time:

```
docker run \
  -p 127.0.0.1:8080:8080 \
  -v relay-data:/data \
  flockdeck-relay serve \
    -public-url https://relay.example.com \
    -ide-client-origin https://app.relay.example.com \
    -addr :8080 \
    -trust-proxy \
    -data /data
```

`-v relay-data:/data` is the volume that has to survive restarts; see
[Storage and data](storage-and-data.html). The image runs as a non-root user
that owns `/data`, so a fresh named volume works as is. The port is published
on loopback only, for a proxy on the same machine: with `-trust-proxy` the
relay must be reachable only through the proxy.

## On Kubernetes

The kit has a Helm chart, `deploy/helm/flockdeck-relay`. It runs exactly one
pod and replaces it on an upgrade instead of rolling it: the relay keeps every
desktop's connection in memory, so a second replica would be a second relay
that knows only some of the desktops. It needs Kubernetes 1.24 or later,
Helm 3, an ingress that passes WebSockets through without buffering, a TLS
certificate for the relay's hostname, and the pull token issued with the
licence. A values file sets at least `publicUrl` and `ideClientOrigin`. The
chart's `registration` is `invite` unless you change it, so each new account
needs an invite (see [Admin and invites](admin-and-invites.html)). The chart's
README covers installing it, and its `values.yaml` describes every setting.

## Three ways to terminate TLS

### 1. The relay's own ACME client

If DNS for the relay's hostname points straight at the machine running it,
the relay can get and renew its own certificate from Let's Encrypt:

```
flockdeck-relay serve -acme-domain relay.example.com -acme-email ops@example.com -ide-client-origin https://app.relay.example.com -data /data
```

It listens on `:443` unless you give `-addr`, and on `:80` for the challenges
and a redirect to https. `-public-url` defaults to `https://` and the first
domain. A comma-separated list of domains gets a certificate for each, and one
of them has to be the host of `-public-url`. The certificates are kept in
`acme` under `-data`. It can't be combined with `-tls-cert`.

### 2. Your own certificate

```
flockdeck-relay serve -public-url https://relay.example.com -ide-client-origin https://app.relay.example.com -addr :443 -tls-cert /etc/relay/fullchain.pem -tls-key /etc/relay/privkey.pem -data /data
```

`-tls-cert` and `-tls-key` go together, and `-public-url` has to be
`https://`. Renewed files are picked up within a minute, without a restart.

### 3. Behind a reverse proxy or load balancer

If something else (an ingress controller, a load balancer, another proxy)
terminates TLS, run the relay on plain HTTP behind it:

```
flockdeck-relay serve -public-url https://relay.example.com -ide-client-origin https://app.relay.example.com -addr 127.0.0.1:8080 -trust-proxy -data /data
```

`-public-url` is the address the relay gives desktops and devices, even
though it listens on plain HTTP. `-trust-proxy` makes it take the client
address from `X-Forwarded-For` instead of the TCP connection, which is the
proxy's.

The proxy has to pass WebSocket upgrades through without buffering. With
Caddy that is:

```
relay.example.com {
	reverse_proxy 127.0.0.1:8080
}
```

## Confirm it's up

- `/healthz` answers as soon as the process is up.
- `/readyz` answers once its storage is ready; with MySQL, once the database
  answers. Point a readiness probe at this one.
