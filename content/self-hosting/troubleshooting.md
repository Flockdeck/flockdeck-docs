# Troubleshooting

Common problems on a first self-hosted deployment, and where to look.

## The relay won't start

It prints what is wrong and exits. The usual ones are a missing
`-ide-client-origin` or `-public-url`, a flag that goes with another one
given alone (`-acme-email` without `-acme-domain`, `-audit-ip` without
`-audit`), and `-require-verified-registration` without `-mail-from` or its
token. See [Configuration](configuration.html).

## Desktops or devices can't connect at all

Check that the reverse proxy or load balancer in front of the relay passes
WebSocket upgrades through without buffering; see
[Requirements](requirements.html). A proxy that works for ordinary HTTP
traffic can still break WebSockets without any error. A computer shows why it
can't connect in Settings, "Remote and account", and in `flockdeck remote
status`.

## `/readyz` never returns healthy

With MySQL storage, the relay can't reach the database: check `-database` (or
`FLOCKDECK_RELAY_DATABASE_URL`), that the database exists, and `-database-ca`
if the database's certificate is signed by a CA of its own. With the embedded
database, check that `-data` points at a directory the relay's process can
write to.

## Certificate errors

- With `-acme-domain`, the relay has to be reachable on ports 80 and 443
  directly from the internet. Behind a proxy or load balancer, use
  `-tls-cert`/`-tls-key` or terminate TLS at the proxy instead; see
  [Deploying the relay](deploying-the-relay.html).
- With `-tls-cert`/`-tls-key`, check that the process can read the files.
  Renewed files are picked up within a minute.

## A computer registers with the shared relay instead of yours

Run `flockdeck remote enable` with `--relay` and `--client-origin` on that
computer, as in [Connecting desktops](connecting-desktops.html).
`flockdeck remote status` prints the relay it uses.

## Devices can't pair, or the client can't reach the relay

Check that the relay runs with `-ide-client-origin` set to the origin your
browser client is served from, that each computer was enabled with the same
origin in `--client-origin`, and that the client was built with your relay's
address (`make web-remote RELAY=wss://relay.example.com`).

## New computers can't register

If `-registration` is `invite`, every new account needs a code from
`flockdeck-relay invite` first; see [Admin and invites](admin-and-invites.html).
If it's `closed`, no new account can be created, but a computer can still join
an existing account with a join code. A join fails once the account has
`-max-hosts` computers, until one is removed.

## Rate limiting

The rate limits (see [Configuration](configuration.html#limits)) count per
client address. Behind a proxy without `-trust-proxy`, the relay sees every
request as coming from the proxy and limits everyone behind it together. Turn
`-trust-proxy` on, and make sure the proxy sets `X-Forwarded-For`.
`flockdeck-relay stats` shows how many requests each limit has refused.

## Still stuck

Check `/healthz` and `/readyz` first. A relay that isn't up yet looks like
every problem above at once.
