# Pairing and roles

Remote access is off until you turn it on at the machine: Settings, "Remote
and account", "Remote access", or `flockdeck remote enable`. If the relay asks
for a join code or an invite, enter it there, or set `FLOCKDECK_REMOTE_JOIN` or
`FLOCKDECK_REMOTE_INVITE` for the command. See
[a machine with no screen](headless.md#4-turn-on-remote-access).

1. In Settings, "Remote and account" or "Devices", press "Pair a device", or
   run `flockdeck remote pair`. Settings shows a QR code first, then the link
   with Copy link; the command prints both in a terminal. The link works
   once, and the dialog counts down its 10 minutes, even if the relay
   restarts meanwhile. Once it has expired, New link makes another.
2. Scan the code with the other device's camera, or open the link there, and
   name the device. On an iPhone, add the page to the Home Screen before you
   press Pair, as the naming step says. While the device makes its keys, it
   says "Your browser may ask to save a passkey for Flockdeck. Save it: this
   device uses it to confirm it is you before it grants access to another
   device." It then shows a 40 digit safety code: when it matches the one
   shown at the machine, the device is yours. The code stays shown while the
   device waits, under "On *machine*, check that it shows this safety code,
   then choose Verify. If the dialog there was closed, choose Verify beside
   this device under Settings > Devices, or run flockdeck remote verify."
3. At the machine, check the code. The Settings dialog moves on to it by
   itself once the device has opened the link; from a terminal, run
   `flockdeck remote verify`. Answer yes only if every digit matches. The
   device joins as Watch. In Settings, the dialog then moves on to "Make
   *device* an Owner?", which says what an Owner can do: Grant access makes
   it one, and Cancel leaves it Watch. Straight after Verify, it says "You
   compared its safety code when you verified it." and does not ask for the
   code again.

While remote access is off, Devices says so, with a button to Remote and
account, where it is turned on. There it says "Off: no device can reach
*machine* from outside. Turn it on to use Flockdeck from your phone, then
choose Pair a device." The Join code and Invite fields stay empty for a new
account. Once it is on, "Remote and account" has Pair a
device, with the remote page's address under it, which `flockdeck remote
status` also prints. A phone
that opens the remote page with no desktop paired says to scan the code from
Pair a device with its camera. Pasting a link and pairing by email are under
"Other ways to pair", which opens by itself after an incomplete link and says "That pairing link is incomplete. Copy all of it, or make a new one on your desktop with Pair a device." A phone that cannot reach the relay while pairing says "Could not reach Flockdeck Remote. Check that this device is online."

A join code for another desktop, made in Settings or with
`flockdeck remote join-code`, comes with a QR code of the code. A desktop cannot scan it: it is there to carry the code to the
other desktop with your phone.

A verified device has one of two roles. Watch can look. Owner can also type,
change files and commit. A Watch device has no buttons or menu items that
change something. Checkboxes and switches still show their setting, greyed
out, and a screen only an Owner can use says "Only an Owner device can do
this". Change the role with Make Owner... or Make Watch... on the device's row in
Settings, under "Devices", or with
`flockdeck remote role <device> owner|watch`. `flockdeck remote list` shows
the devices, and `flockdeck remote revoke <device>` removes one along with any
device it added. A removed device disconnects at once, and can come back only
by pairing again. For a device paired by email while pairing by email is on,
the revoke says "It can pair again by email as Watch while email pairing is
on. Turn it off to stop that." with Turn off email pairing. A revoke, rename
or role change the disk could not save is saved again as soon as it can be,
so it holds after a restart. Settings has the same list under "Devices", and what the
devices did under "Audit log".

Some things work only at the machine itself, among them turning remote access
on, changing the relay and quitting Flockdeck.

## Pairing by email

A phone or browser can also pair without a link from the machine. On the
remote page, open "Other ways to pair", enter your account's email address
and press "Email me a link". The link works once, for 10 minutes, and only on the
device that asked for it. Asking again, because the first email is slow, does
not stop the first link working. For an address the relay will not send to,
such as one with no dot in its domain, the page says "Flockdeck cannot use
that email address". Open the link on the device that asked and name the device. It pairs with
every desktop on the account that allows pairing by email, and shows the
safety code for each one. A device removed from a desktop can pair with it
again this way. A desktop that already has as many devices as it can hold
says so: remove one in Settings, under "Devices", and ask for a new link.

"Allow pairing by email" is on for every desktop by default. With it on, the
relay can add a device to that desktop from an emailed link. A device paired by
email joins as Watch, and Flockdeck tells you at once: every Owner device
with push on gets a notification, whatever its other push switches say, the
desktop app shows "A device was added by email", and the window's notice
names the device and offers Remove. Settings, under "Devices", marks it
"added by email". To confirm it, press Confirm... on its row, check that the
device shows the same safety code, tick The codes match and press Confirm. It
stays Watch, and a device can't confirm another. If the codes differ, remove
it. On a browser paired by email, the desktop stays unconfirmed until you
compare the codes there and press The codes match. To give it full control, make it an Owner at the machine, with
"Compare codes, then make Owner..." on its row or with the command. The
command shows the device's safety code and asks you to compare it, so run it
in a terminal; it will not take its answer from a pipe:

```sh
flockdeck remote role <device> owner
```

To turn pairing by email off, use the switch in Settings, under "Devices", or
run:

```sh
flockdeck remote email-pairing off
```

An Owner device can turn it off too. Turning it back on happens only at the
machine, with the switch or `flockdeck remote email-pairing on`.
`flockdeck remote email-pairing` on its own says whether it is on.

## Desktops on your account

Each machine that runs Flockdeck with remote access on is a desktop on your
relay account. Settings, "Remote and account", lists them under Desktops, each
with its state: "This desktop", "Online", "Last seen" and a date, or "Not seen
yet". From the command line:

```sh
flockdeck remote desktops
```

prints one line for each desktop: its id, its name and its state, with "(this
desktop)" after this one's name.

To put another machine on the same account, once remote access is on, press
"Create code" under "Add another desktop", which "Makes a join code that puts
another desktop on this account." It shows a code that works once, when it expires,
and the command to run on the other desktop:

```sh
FLOCKDECK_REMOTE_JOIN=<code> flockdeck remote enable
```

From the command line,

```sh
flockdeck remote join-code
```

prints the same: the code, when it expires, the command for the other
desktop, and the code as a QR code. On the other desktop you can also enter
the code in Settings, under "Join code from another desktop", before turning
remote access on. Like a pairing link, a join code is not shown in a terminal
inside Flockdeck: run the command over SSH or in a console outside it.
`flockdeck remote enable` with a join code, another relay or another client
origin is refused inside Claude Code and in Flockdeck's terminals too; a plain
`flockdeck remote enable` works there.

To take a desktop off the account, press Remove... beside it, or run
`flockdeck remote remove <desktop>` with its name or id. Both ask first. Only
that desktop goes. The desktops and devices it added stay. With no desktop
named, `flockdeck remote remove` removes this desktop: remote access turns off
and its relay credential is deleted. Paired devices are kept, and
`flockdeck remote enable` joins an account again. `remote remove` cannot be run
inside Claude Code.

Removing the machine you are connected to from a phone or browser ends that
connection. Only someone at that machine can turn remote access on again.

## Working in a remote window

A remote window's browser tab is titled "*machine* · Flockdeck", led by how
many sessions wait, so tabs on two machines can be told apart. The Remote
chip in the toolbar goes back to the list of machines; on hover it says
"Leave *machine* and choose another machine".

Something only the machine's own window may do is refused in a remote window
with "Only a window on *machine* itself can do this".

A save made as the connection drops says "Not saved yet: the connection is
lost. It is saved once it is back." It is saved when the connection returns.
If the file changed on disk meanwhile, Flockdeck asks first, as for any save.

## Deleting the account

Delete account, at the foot of Settings, "Remote and account", deletes the
relay account with every desktop on it, this one included. Remote access
turns off on each of them, and no device can reach them through the relay until
they join an account again. Paired devices are kept. To confirm, type `delete`
in the dialog. This cannot be undone. Afterwards the account's email address
gets one email saying the account was deleted, with the names of the desktops
that went with it. Turning remote access on again makes a new account.

From the command line:

```sh
flockdeck remote delete-account
```

says what goes, then asks you to type `delete`. Anything else deletes nothing.
It needs an interactive terminal and cannot be run inside Claude Code.

Only a desktop on the account can delete it. On a paired phone or browser the
button is greyed out and says to delete the account from a desktop on the
account, so a lost or stolen device cannot delete it.

While the account has a subscription, both refuse and say to cancel it from
Billing first, because deleting the account does not cancel it. The account can
be deleted once the period you paid for has ended.

## When the trial or subscription ends

A phone or browser paired with a desktop whose account has no trial or
subscription left can't connect to it. It says "Flockdeck Remote's trial or
subscription has ended for this account" and to subscribe in Flockdeck on your
desktop, under Settings > Remote and account. It has no Try again button: it keeps
trying by itself, and connects once the account has a trial or subscription
again. Choose another machine goes back to your list.
