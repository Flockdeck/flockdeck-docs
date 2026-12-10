# Troubleshooting

The ways a first self-hosted deployment usually goes wrong, and where to
look.

## Desktops or devices can't connect at all

Almost always a proxy swallowing WebSocket upgrades. If the relay is behind
a reverse proxy or load balancer, confirm it's configured to forward
WebSocket connections through unbuffered; see
[Requirements](requirements.html). A proxy that works for ordinary HTTP
traffic can still break this without any error.

## `/readyz` never returns healthy

With MySQL storage, this means the relay can't reach the database: check
`-database` (or `FLOCKDECK_RELAY_DATABASE_URL`), that the database exists,
and `-database-ca` if the connection needs a CA certificate. With the
embedded database, check that `-data` points at a directory the relay's
process can actually write to.

## Certificate errors

- Using `-acme-domain`: the relay needs to be reachable on ports 80 and 443
  directly from the internet for the ACME challenge to complete. Behind a
  proxy or load balancer, use `-tls-cert`/`-tls-key` or terminate TLS at the
  proxy instead; see [Deploying the relay](deploying-the-relay.html).
- Using `-tls-cert`/`-tls-key`: the relay reloads these when they change, so
  check the files were actually replaced (not just touched) and that the
  process can read them.
- Using `-desk-domain`: this needs a *wildcard* certificate covering
  `*.relay.example.com`, not just the base domain.

## A computer registers with the shared relay instead of yours

Run `flockdeck remote enable` with `--relay` and `--client-origin` on that
computer, as in [Connecting desktops](connecting-desktops.html).
`flockdeck remote status` prints the relay it uses.

## Devices can't pair, or the client can't reach the relay

Check that the relay runs with `-ide-client-origin` set to the origin your
browser client is served from, and that each computer was enabled with the same
origin in `--client-origin`. The client has to be built with your relay's
address (`make web-remote RELAY=wss://relay.example.com`).

## New computers can't register

If `-registration` is `invite`, every new computer needs a code from
`flockdeck-relay invite` first; see [Admin and invites](admin-and-invites.html).
If it's `closed`, no new account can be created, but a computer can still join
an account with a join code. Check `-max-hosts` too: it is per account, so a
join fails once that account has that many computers, until one is removed.

## Rate limiting

`-register-per-hour`, `-pair-per-minute` and `-connects-per-minute` (see
[Configuration](configuration.html)) are all per source address. Behind a
proxy, if `-trust-proxy` isn't set, the relay sees every request as coming
from the proxy's own address and rate-limits everyone behind it together.
Turn it on, and make sure the proxy sets the forwarded headers it
relies on.

## Still stuck

Check that the relay reports itself healthy (`/healthz` and `/readyz`)
before chasing anything else. A relay that isn't up yet produces symptoms
that look like every problem above at once.
