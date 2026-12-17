# Connecting desktops

To use your relay instead of the shared one at `remote.flockdeck.ai`, each
computer running Flockdeck needs the relay's address and the origin of a
browser client built for that relay.

## Host the browser client

Phones and browsers run a client that the relay does not serve. Build one with
your relay's address in it, from a checkout of
[Flockdeck](https://github.com/Flockdeck/flockdeck) at the release your
computers run:

```sh
make web-remote RELAY=wss://relay.example.com
```

The files are written to `ide/web/dist-remote`. Serve them on an origin of
their own, such as `https://app.relay.example.com`, on hosting with
credentials separate from the relay's. The relay's repository has a server for them,
`flockdeck-ide-client`, which sets the headers the client needs; run it behind
something that terminates TLS:

```sh
flockdeck-ide-client -dir ide/web/dist-remote -relay-host relay.example.com
```

To serve the files from other static hosting, use the content security policy
and other headers in section 8.7 of `ide/docs/channel.md` in the Flockdeck
repository. To publish hashes others can check the build against, see [a
machine with no screen](/ide/headless.html#published-hashes-of-the-browser-client).

Start the relay with `-ide-client-origin https://app.relay.example.com`.

## Turn on remote access against your relay

On each computer, from a terminal that is not inside Claude Code or
Flockdeck:

```sh
flockdeck remote enable --relay https://relay.example.com --client-origin https://app.relay.example.com
```

This registers the computer with your relay and turns remote access on.
Pairing links then point at your client. The relay can also be changed in
Settings, "Remote and account", at the machine itself, where "Use the
default relay" puts the default back in the field before Change relay...; the client origin is
set only by the command.

If the relay runs with `-registration invite`, a new account needs an invite
code from an admin (see [Admin and invites](admin-and-invites.html)). Give it
in the command's environment, or under "Invite (optional)" in Settings:

```sh
FLOCKDECK_REMOTE_INVITE=<code> flockdeck remote enable --relay https://relay.example.com --client-origin https://app.relay.example.com
```

Pairing a phone or browser then works as in
[pairing and roles](/ide/pairing.html).

## A second computer on the same account

A plain `flockdeck remote enable` on a second computer creates a separate
account. To add it to an existing account, make a join code on the first
computer: Settings, "Remote and account", "Add another desktop", Create code, or run `flockdeck remote join-code`. On the second computer,
enter the code under "Join code from another desktop", or set
`FLOCKDECK_REMOTE_JOIN` for the `enable` command.
Joining needs no invite and works with `-registration closed`. A join fails
once the account has `-max-hosts` computers.

`flockdeck remote desktops` lists the computers on the account, and
`flockdeck remote remove <desktop>` takes one off it.

## On a relay that verifies email

On a relay run with `-require-verified-registration`, `flockdeck remote enable`
prints the address of a page on the relay and a confirmation code, then waits.
Enter your email address on that page, open the link the relay emails you, and
enter the code on the page it opens. If the address already has an account,
the computer joins it.

## Moving a computer to another relay

Run `flockdeck remote enable` with the other relay's `--relay` and
`--client-origin`, or change the relay in Settings, "Remote and account". The
computer registers with the new relay, and every device paired with it pairs
again. To go back to the shared relay:

```sh
flockdeck remote enable --relay https://remote.flockdeck.ai --client-origin https://app.flockdeck.ai
```

## Checking which relay a computer uses

Settings, "Remote and account" shows the relay, and `flockdeck remote status`
prints it.
