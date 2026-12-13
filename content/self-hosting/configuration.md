# Configuration

Every flag `flockdeck-relay serve` takes for a self-hosted relay, with the
environment variable that does the same thing where one exists. A flag wins
over its environment variable if both are set. `flockdeck-relay serve -h`
prints the same list, and also the flags for trials, subscriptions and
billing (`-enforce-plans`, `-trial-length`, `-grace-length`, `-plan-names`,
`-billing-addr` and `-billing-url`), which a self-hosted relay leaves unset.

## Network and TLS

| Flag | Env | Default | What it does |
| --- | --- | --- | --- |
| `-public-url` | `FLOCKDECK_RELAY_PUBLIC_URL` | | The address people open, at the root of its host. Required, except with `-acme-domain`, where it defaults to `https://` plus the first domain. Must be `https://` when the relay serves TLS itself. |
| `-ide-client-origin` | `FLOCKDECK_RELAY_IDE_CLIENT_ORIGIN` | | The origin of the browser client, hosted apart from the relay. Required. The remote channel takes WebSockets only from this origin, and the relay's root redirects to it. It has to be `https://` on a relay served over https, and can't be the relay's own origin. See [Connecting desktops](connecting-desktops.html). |
| `-addr` | | `:8080` (`:443` with `-acme-domain`) | Address to listen on. |
| `-trust-proxy` | | off | Take the client address from `X-Forwarded-For` instead of the TCP connection. Only turn this on when every request comes through a proxy that sets it. A relay serving TLS itself logs a warning if it is set. |
| `-acme-domain` | | | Get a certificate from Let's Encrypt for this domain, and for any other names the relay answers to, comma-separated after it. One name has to be the host of `-public-url`. Not with `-tls-cert`. |
| `-acme-email` | | | Contact address for Let's Encrypt. Refused without `-acme-domain`. |
| `-http-addr` | | `:80` | With `-acme-domain`, the address answering ACME challenges and redirecting to https. Refused without `-acme-domain`. |
| `-tls-cert` / `-tls-key` | | | Your own certificate and key, which go together. Renewed files are picked up within a minute. |
| `-admin-addr` | | `127.0.0.1:8081` | Address for the admin endpoints that `invite`, `stats`, `plan`, `account`, `desktop`, `audit export` and `backup` use. Keep it on loopback unless an admin panel in another pod reads them. Empty turns them off. See [Admin and invites](admin-and-invites.html). |
| `-admin-token-file` | `FLOCKDECK_RELAY_ADMIN_TOKEN` | | File holding the admin endpoints' token, at least 32 characters. Without it the relay makes one at start. |

## Storage

| Flag | Env | Default | What it does |
| --- | --- | --- | --- |
| `-data` | | `data` | Directory for the embedded database, ACME certificates and the admin credentials. |
| `-database` | `FLOCKDECK_RELAY_DATABASE_URL` | | MySQL DSN, in place of the embedded database. See [Storage and data](storage-and-data.html). |
| `-database-ca` | `FLOCKDECK_RELAY_DATABASE_CA` | | File holding the CA certificate the database's TLS certificate is signed by, or the PEM text itself in the environment variable. Refused without `-database`. |

## Accounts and registration

| Flag | Env | Default | What it does |
| --- | --- | --- | --- |
| `-registration` | | `open` | Who may create an account: `open`, `invite` (needs a code from `flockdeck-relay invite`, see [Admin and invites](admin-and-invites.html)) or `closed`. Joining an existing account with a join code always works (see [Connecting desktops](connecting-desktops.html#a-second-computer-on-the-same-account)). |
| `-max-hosts` | | `10` | Desktops per account (0: no limit). |
| `-max-pairings` | | `5` | Unused join codes per account at once; a new one replaces the oldest (0: no limit). |
| `-pairing-ttl` | | `10m0s` | How long a join code lasts. More than 0. |
| `-account-retention` | | `2160h0m0s` | How long an account may go unused before it is deleted with its desktops, unless it has a subscription. At least 24h; a shorter value is refused at start. 0 keeps accounts for good. See [Storage and data](storage-and-data.html#how-long-accounts-are-kept). |

## Limits

Rate limits count per client address. Behind a proxy, they need
`-trust-proxy`.

| Flag | Env | Default | What it does |
| --- | --- | --- | --- |
| `-register-per-hour` | | `5` | Accounts made, and join codes that don't work, per client address per hour (0: no limit). |
| `-connects-per-minute` | | `60` | Calls made with a desktop token that doesn't work, to the desktop API and the remote channel, per client address per minute (0: no limit). |
| `-ide-attempts-per-minute` | | `30` | Pairing and connect attempts per client address per minute (below 0: no limit). |
| `-ide-host-attempts-per-minute` | | `60` | Connects, rendezvous calls, route sets and control connections per desktop per minute (below 0: no limit). |
| `-ide-controls` | | `1000` | Desktops connected at once (below 0: no limit). |
| `-ide-controls-per-address` | | `20` | Desktops connected from one address at once (below 0: no limit). |
| `-ide-tunnels` | | `512` | Tunnels open at once (below 0: no limit). |
| `-ide-tunnels-per-address` | | `32` | Tunnels open from one address at once (below 0: no limit). |
| `-ide-tunnels-per-host` | | `32` | Tunnels open to one desktop at once (below 0: no limit). |
| `-ide-waiting` | | `1024` | Device sockets not yet joined to a desktop (below 0: no limit). |
| `-ide-waiting-per-address` | | `8` | Such sockets from one address (below 0: no limit). |
| `-ide-waiting-per-network` | | `32` | Such sockets from one IPv4 /24 or IPv6 /48 (below 0: no limit). |
| `-ide-waiting-per-host` | | `8` | Such sockets for one desktop (below 0: no limit). |
| `-ide-dial-timeout` | | `0` (10s) | How long a desktop has to dial a tunnel. |
| `-ide-first-message-timeout` | | `0` (5s) | How long a new socket has to say what it wants. |

## Logging and memory

| Flag | Env | Default | What it does |
| --- | --- | --- | --- |
| `-log-level` | | `info` | `debug`, `info`, `warn` or `error`. |
| `-log-format` | | `text` | `text`, as `key=value` pairs, or `json`, one object a line, for a log collector. |
| `-memory-limit` | | | A soft limit on the memory the relay uses, written as `GOMEMLIMIT` is, for example `220MiB`. Nearing it, the garbage collector works harder. Without the flag, the `GOMEMLIMIT` environment variable applies, if set. |

## Verified registration

| Flag | Env | Default | What it does |
| --- | --- | --- | --- |
| `-require-verified-registration` | `FLOCKDECK_RELAY_REQUIRE_VERIFIED_REGISTRATION` | off | Require an email address, confirmed with a link, before `flockdeck remote enable` may create an account. Needs `-mail-from` and `FLOCKDECK_RELAY_POSTMARK_TOKEN`. |
| `-mail-from` | | | The address verification emails are sent from. Needed with `-require-verified-registration`, and refused without it. |
| `-verify-email-per-hour` | | `5` | Verification emails started or resent per client address per hour (0: no limit). |
| `-verification-ttl` | | `30m0s` | How long the link in a verification email works. |

The mail service's server token is read only from
`FLOCKDECK_RELAY_POSTMARK_TOKEN`, so it never appears in a process listing.
The relay refuses to start with `-require-verified-registration` unless the
token and `-mail-from` are both set.

With it on, an email address has one account. A computer that enrols with an
address that already has an account joins that account instead of making a
second one; a `closed` relay doesn't. [Connecting
desktops](connecting-desktops.html#on-a-relay-that-verifies-email) has what
the person enrolling sees.

## Push notifications

| Flag | Env | What it does |
| --- | --- | --- |
| `-vapid-private-key` | `FLOCKDECK_RELAY_VAPID_PRIVATE_KEY` | The private key push notifications are signed with, base64url or PEM. Without it, no pushes are sent. |
| `-vapid-public-key` | `FLOCKDECK_RELAY_VAPID_PUBLIC_KEY` | The matching public key, base64url. Worked out from the private key when left out. |

Make a pair once with:

```
flockdeck-relay vapid-keys
```

It prints `FLOCKDECK_RELAY_VAPID_PUBLIC_KEY=...` and
`FLOCKDECK_RELAY_VAPID_PRIVATE_KEY=...` lines. Keep the pair: a device
subscribed under one pair is sent nothing signed with another. Give the
private key in the environment variable to keep it out of a process listing.
The relay also needs outbound HTTPS to the browsers' push services.

## Audit log

| Flag | Env | Default | What it does |
| --- | --- | --- | --- |
| `-audit` | | off | Keep the audit log: desktops enrolled and removed, invites made, accounts deleted and the log exported, with who did it and when. |
| `-audit-ip` | | off | With `-audit`, also record the address each event came from. Refused without `-audit`. |
| `-audit-retention` | | `0` (for good) | With `-audit`, how long events are kept. Refused without `-audit`. |

See [Security and privacy](security-and-privacy.html#the-audit-log) for what
it records, and [Admin and invites](admin-and-invites.html#exporting-the-audit-log)
for exporting it.

## An example

Behind a reverse proxy, with MySQL, registration by invite only, and push
notifications on. The database address and the VAPID private key are in the
environment, so neither appears in a process listing.

```
export FLOCKDECK_RELAY_DATABASE_URL="flockdeck:$MYSQL_PASSWORD@tcp(db.internal:3306)/flockdeck_relay?tls=true"
export FLOCKDECK_RELAY_VAPID_PRIVATE_KEY="$VAPID_PRIVATE_KEY"
flockdeck-relay serve \
  -public-url https://relay.example.com \
  -ide-client-origin https://app.relay.example.com \
  -addr 127.0.0.1:8080 \
  -trust-proxy \
  -registration invite
```
