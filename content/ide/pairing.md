# Pairing and roles

Remote access is off until you turn it on at the computer: Settings, "Remote
and account", "Remote access", or `flockdeck remote enable`. A relay that wants
a join code or an invite takes it there, or from `FLOCKDECK_REMOTE_JOIN` or
`FLOCKDECK_REMOTE_INVITE` for the command. See
[a machine with no screen](headless.md#4-turn-on-remote-access).

1. Run `flockdeck remote pair`, or press "Pair a device" in Settings. The link
   works once, for 10 minutes.
2. Open it on the other device and name the device. It shows a 40 digit safety
   code.
3. At the computer, run `flockdeck remote verify` and answer yes only if every
   digit matches.

A verified device has one of two roles. Watch can look. Owner can also type,
change files and commit. Change it with
`flockdeck remote role <device> <owner|watch>`. `flockdeck remote list` shows
the devices and `flockdeck remote revoke <device>` removes one, with any device
it added. Settings, "Devices" shows the same list, and Settings, "Audit log"
what the devices did.

Some things work only at the computer itself, among them turning remote access
on, changing the relay, and quitting the host.

Pairing by email, if your account offers it, is set under Settings, "Remote and
account", "Pair by email".
