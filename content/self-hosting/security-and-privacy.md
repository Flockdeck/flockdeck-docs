# Security and privacy

What a relay, yours or the shared one, can and can't see. The channel is
specified in full in `ide/docs/channel.md` in the
[Flockdeck repository](https://github.com/Flockdeck/flockdeck).

## What the relay carries

The Flockdeck host and a paired device each connect out to the relay, which
joins the two connections and copies bytes between them. Inside that, the
device and the host run TLS 1.3 end to end, with a key exchange that combines
ML-KEM-1024 and ECDH P-384. Terminal, file and git traffic is encrypted with
keys the relay never holds, and records are padded to 1,024 bytes. This works
the same way on the shared relay and on a relay you run yourself.

The relay sees source addresses, times, byte counts, message sizes and timing,
and which host each device connects to.

## Who decides which devices get in

The host keeps the list of paired devices, not the relay. Both ends pin each
other's keys. A newly paired device gets nothing from the host until someone
at the computer compares its 40-digit safety code and accepts it. A relay
cannot add a device.

## The browser client

Phones and browsers run a client served from static hosting of its own, apart
from the relay. Host it on infrastructure you control, with credentials
separate from the relay's. See [Connecting desktops](connecting-desktops.html).

The relay's root redirects to the browser client, and
its only pages are the two that run a verified registration (`/auth/verify`
and `/verify`), which load nothing from third parties.

## What the relay stores

None of the traffic between a host and a device is written to the relay's
storage. [Storage and data](storage-and-data.html) lists what is kept: account
and desktop records, codes waiting to be used, and hashes of credentials. A
desktop that registered and never connected is removed after 7 days. An
account nothing has used for `-account-retention` (90 days by default) is
deleted with its desktops; see [How long accounts are
kept](storage-and-data.html#how-long-accounts-are-kept).

## Push notifications

A push notification has no content. The host asks the relay to send one, and
the relay posts an empty push, signed with its VAPID key, to the device's push
service. The relay stores no subscription. The relay and the push service
learn only that a device was notified, and when.

## Turning remote access off

Remote access is off until someone at the computer turns it on. With it off,
the host does not connect to a relay.

## The audit log

`-audit` (see [Configuration](configuration.html)) turns on the relay's log of
desktops enrolled and removed, invites made, accounts deleted and audit
exports, with who did each and when. It never records an email address or
anything a desktop carries.

The relay has no record of the phones and browsers paired with a computer.
Their pairing, and what they do, are in the computer's own audit log, under
Settings, "Audit log".

`-audit-ip` adds the address each event came from, and `-audit-retention`
bounds how long events are kept. Both need `-audit`.

## Operating a relay securely

Serve the relay over HTTPS (see [Requirements](requirements.html)), keep the admin
API on loopback (`-admin-addr`; empty turns it off, see
[Admin and invites](admin-and-invites.html)), back up and restrict access to
the data directory or database, and keep the relay current (see
[Upgrading](upgrading.html)).
