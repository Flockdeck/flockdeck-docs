# Security and privacy

What a relay, yours or the shared one, can and can't see, so you can weigh it
against your own rules. The channel is specified in full in
`ide/docs/channel.md` in the [Flockdeck repository](https://github.com/Flockdeck/flockdeck).

## What the relay carries

The Flockdeck host and a paired device each connect out to the relay, which
joins the two connections and copies bytes between them. Inside that, the
device and the host run TLS 1.3 end to end, with a key exchange that combines
ML-KEM-1024 and ECDH P-384. Terminal, file and git traffic is encrypted with
keys the relay never holds, and records are padded to 1,024 bytes. This works
the same way on the shared relay at `remote.flockdeck.ai` and on a relay you
run yourself.

The relay sees source addresses, times, byte counts, message sizes and timing,
and which host each device connects to. It can delay, drop or disconnect
traffic.

## Who decides which devices get in

The host keeps the list of paired devices, not the relay. Both ends pin each
other's keys. A newly paired device stays unverified, and gets nothing from the
host, until someone at the computer compares its 40 digit safety code and says
yes. A relay cannot add a device of its own.

## The browser client

Phones and browsers run a client served from static hosting of its own, apart
from the relay. The client's code runs with the device's keys, so host it on
infrastructure you control, with credentials separate from the relay's, and
serve it with the headers in section 8.7 of `ide/docs/channel.md`. See
[Connecting desktops](connecting-desktops.html).

## Pages and what they may run

The relay's own pages, such as account and sign-in, take scripts only from the
relay (`script-src 'self'`, no inline script) and open sockets only to it. The
two small pages that run a verified registration (`/auth/verify` and
`/verify`) are the exception: their script is inline, so their policy allows
`'unsafe-inline'` for scripts. They still allow no third-party script, style or
connection.

## What the relay stores

None of the traffic between a host and a device is written to the relay's
storage. [Storage and data](storage-and-data.html) lists what is kept: account
and machine records. A machine that registered and never connected is removed
after 7 days, and only the machine: its account stays. A machine that did
connect is never removed for being quiet. An account nothing has used for
`-account-retention` (90 days by default) is deleted with its machines; see
[How long accounts are kept](storage-and-data.html#how-long-accounts-are-kept).

## Push notifications

A push notification has no content. The host asks the relay to send one, and
the relay posts an empty push, signed with its VAPID key, to the device's push
service. The relay stores no subscription. The relay and the push service learn
only that a device was notified, and when.

## Turning remote access off

Remote access is off until someone at the computer turns it on. With it off,
the host does not connect to a relay and sends it nothing.

## Plans and billing

A relay you run for yourself has no plans. A relay run with `-enforce-plans`
(on by default once `-billing-url` is set, as on the shared relay) holds an
account's plan and when its trial or paid time ends, and nothing about who
pays: the billing service keeps that. When Flockdeck asks to subscribe, the
relay makes a link that names the account, is signed with a key the relay and
the billing service share, and works once, for ten minutes. The browser takes
it to the billing service, which opens Paddle. The relay itself calls nothing:
the billing service calls it to set the plan.

## The audit log

`-audit` (see [Configuration](configuration.html)) turns on the relay's log of
what it handles itself. For a Flockdeck 1.0 computer that is when it was
enrolled or removed, changes to its account such as pairing by email, accounts
deleted, admin actions, and browsers that sign in to the relay's own pages,
with times. It never records what was typed or shown.

The relay logs nothing about the phones and browsers paired with a computer.
Their pairing, and what they do, are in the computer's own audit log, under
Settings, "Audit log".

`-audit-ip` adds the address each event came from, and `-audit-retention`
bounds how long events are kept. Both need `-audit`; without it the relay
refuses to start.

## Operating a relay securely

Run it like any other service that proxies encrypted traffic for your
organisation: TLS on every hop (see [Requirements](requirements.html)), the
admin API kept off the public network (`-admin-addr` defaults to loopback; set
it to empty to turn the admin endpoints off, see
[Admin and invites](admin-and-invites.html)), the data directory or database
backed up and access-controlled, and the relay kept current (see
[Upgrading](upgrading.html)).
