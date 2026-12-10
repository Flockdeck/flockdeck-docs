# Connecting desktops

To use your relay instead of the shared one at `remote.flockdeck.ai`, each
computer running Flockdeck needs the relay's address and the address of a
browser client built for that relay. This page is for Flockdeck v1.0.3.

## Host the browser client

Phones and browsers run a client that the relay does not serve. Build one with
your relay's address in it, from a checkout of
[Flockdeck](https://github.com/Flockdeck/flockdeck) at the release your
computers run:

```sh
make web-remote RELAY=wss://relay.example.com
```

The files are written to `ide/web/dist-remote`. Serve them as static files on
an origin of their own, such as `https://app.relay.example.com`, with the
content security policy and other headers in section 8.7 of `ide/docs/channel.md`
in the same repository. To publish hashes others can check the build against,
see [a machine with no screen](/ide/headless.html#published-hashes-of-the-browser-client).

Start the relay with `-ide-client-origin https://app.relay.example.com`. The
relay serves Flockdeck's remote channel only when that is set, and only to a
client from that origin.

## Turn on remote access against your relay

On each computer, from a terminal that is not inside Claude Code:

```sh
flockdeck remote enable --relay https://relay.example.com --client-origin https://app.relay.example.com
```

This registers the computer with your relay and turns remote access on.
Pairing links then point at your client. You can also change the relay in
Settings, "Remote and account", at the computer itself; the client origin is
set only by the command.

If the relay runs with `-registration invite`, it needs an invite code from an
admin (see [Admin and invites](admin-and-invites.html)). Give it in the
command's environment, or under "Invite (optional)" in Settings:

```sh
FLOCKDECK_REMOTE_INVITE=<code> flockdeck remote enable --relay https://relay.example.com --client-origin https://app.relay.example.com
```

Pairing a phone or browser then works as in
[pairing and roles](/ide/pairing.html).

## A second computer on the same account

A plain `flockdeck remote enable` on a second computer creates a separate
account. To add it to an existing account, make a join code on the first
computer: Settings, "Remote and account", "Join code for another computer",
Create code. On the second computer, enter the code under "Join code from
another computer", or set `FLOCKDECK_REMOTE_JOIN` for the `enable` command.
Joining never needs an invite and works with `-registration closed`.
`-max-hosts` is per account, so a join fails once the account has that many
computers.

## Joining by email

On a relay run with `-require-verified-registration`, `flockdeck remote enable`
prints the address of a page on the relay and a confirmation code, then waits.
Type your email address on that page, open the link the relay emails you, and
enter the code on the page it opens. If the address already has an account,
the computer joins it, with the same plan.

## Coming from v0.9.4

A computer updated from the old desktop app keeps its account and its relay,
but its client origin is `https://app.flockdeck.ai` until you set yours. Run
`flockdeck remote enable --client-origin https://app.relay.example.com` on it,
then pair its devices again.

## Moving a computer to another relay

Run `flockdeck remote enable` with the other relay's `--relay` and
`--client-origin`, or change the relay in Settings, "Remote and account". The
computer registers with the new relay. Every device paired with it has to pair
again, because a pairing belongs to the relay and client it was made on. To go
back to the shared relay:

```sh
flockdeck remote enable --relay https://remote.flockdeck.ai --client-origin https://app.flockdeck.ai
```

## Checking which relay a computer uses

Settings, "Remote and account" shows the relay, and `flockdeck remote status`
prints it.
