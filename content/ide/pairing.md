# Pairing and roles

Remote access is off until you turn it on at the computer: Settings, "Remote
and account", "Remote access", or `flockdeck remote enable`. If the relay asks
for a join code or an invite, enter it there, or set `FLOCKDECK_REMOTE_JOIN` or
`FLOCKDECK_REMOTE_INVITE` for the command. See
[a machine with no screen](headless.md#4-turn-on-remote-access).

1. Run `flockdeck remote pair`, or press "Pair a device" in Settings. The link
   works once, for 10 minutes.
2. Open it on the other device and name the device. It shows a 40 digit safety
   code.
3. At the computer, run `flockdeck remote verify` and answer yes only if every
   digit matches.

A verified device has one of two roles. Watch can look. Owner can also type,
change files and commit. Change the role with
`flockdeck remote role <device> <owner|watch>`. `flockdeck remote list` shows
the devices, and `flockdeck remote revoke <device>` removes one along with any
device it added. Settings has the same list under "Devices", and what the
devices did under "Audit log".

Some things work only at the computer itself, among them turning remote access
on, changing the relay and quitting the host.

## Desktops on your account

Each computer that runs Flockdeck with remote access on is a desktop on your
relay account. Settings, "Remote and account", lists them under Desktops, each
with its state: "This computer", "Online", "Last seen" and a date, or "Not seen
yet". From the command line:

```sh
flockdeck remote desktops
```

prints one line for each desktop: its id, its name and its state, with "(this
computer)" after this one's name.

To put another computer on the same account, press "Create code" under "Join
code for another computer". It shows a code that works once, when it expires,
and the command to run on the other computer:

```sh
FLOCKDECK_REMOTE_JOIN=<code> flockdeck remote enable
```

To take a desktop off the account, press Remove beside it, or run
`flockdeck remote remove <desktop>` with its name or id. Both ask first. Only
that desktop goes. The desktops and devices it added stay. With no desktop
named, `flockdeck remote remove` removes this computer: remote access turns off
and its relay credential is deleted. Paired devices are kept, and
`flockdeck remote enable` joins an account again. `remote remove` cannot be run
inside Claude Code.

Removing the computer you are connected to from a phone or browser ends that
connection. Only someone at that computer can turn remote access on again.
