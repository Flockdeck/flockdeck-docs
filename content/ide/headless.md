# Running on a machine with no screen

Flockdeck needs no screen: you reach it from another device through a relay.
The machine needs git and Claude Code 2.1.269 or later, and you need a shell
on it, over SSH or at the console. Use the [latest release](https://github.com/Flockdeck/flockdeck/releases/latest).

Built in are the relay at `https://remote.flockdeck.ai` and the browser client
at `https://app.flockdeck.ai`. Step 4 covers the email address, join code or
invite a relay may ask for.

## 1. Download and check

The latest release's files are at `https://dl.flockdeck.ai/latest/`. The
install section of <https://flockdeck.ai/#install> links them and lists each
one's SHA-256. On the machine, download the archive for its processor:

| Machine | File |
| --- | --- |
| Linux, Intel or AMD | `flockdeck_linux_amd64.tar.gz` |
| Linux, Arm | `flockdeck_linux_arm64.tar.gz` |

```sh
curl -fLO https://dl.flockdeck.ai/latest/flockdeck_linux_amd64.tar.gz
sha256sum flockdeck_linux_amd64.tar.gz
```

Compare the hash `sha256sum` prints with the one the site lists for the file.
Every release, with its signed `checksums.txt`, is on
<https://github.com/Flockdeck/flockdeck/releases>.

The `.deb` and `.rpm` packages install `/usr/bin/flockdeck` and a systemd user
unit that runs it, and start nothing; see [first run](first-run.md#linux). The
steps below use the archive.

To build the program yourself instead, on a machine with Go and Node, in the
repository:

```sh
make web
CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -o flockdeck-linux ./ide/cmd/flockdeck
scp flockdeck-linux ide/deploy/install.sh ide/build/linux/flockdeck.service you@build-01:
```

Use `GOARCH=arm64` for an Arm machine. Then run `sh install.sh flockdeck-linux`
in step 2.

## 2. Install

On the machine, as the user who will own the sessions:

```sh
mkdir flockdeck
tar -xzf flockdeck_linux_amd64.tar.gz -C flockdeck
cd flockdeck
sh install.sh --no-app flockdeck
```

The archive holds `flockdeck`, `flockdeck-app` (the desktop app, not needed
here), `install.sh`, `flockdeck.service`, `LICENSE` and `THIRD-PARTY-NOTICES.md`.
`install.sh` copies the program to `~/.local/bin/flockdeck`. Without
`--no-app` it also copies `flockdeck-app` from beside it, which a machine with
no screen does not need. It installs `flockdeck.service` in
`~/.config/systemd/user` (`$XDG_CONFIG_HOME/systemd/user` if that is set),
starts it, and turns on lingering if it can, so that Flockdeck runs with nobody
logged in. It downloads nothing. A different program or unit already there is
kept with `.old` added. `--no-service` installs the program only.

Install Claude Code by its own instructions. If `command -v claude` or
`command -v git` names a directory other than `~/.local/bin`,
`/usr/local/bin`, `/usr/bin` or `/bin`, add it to the service's PATH:

```sh
systemctl --user edit flockdeck
```

```ini
[Service]
Environment=PATH=/path/to/it:%h/.local/bin:/usr/local/bin:/usr/bin:/bin
```

then `systemctl --user restart flockdeck`. The service does not read your shell
profile, so variables such as `ANTHROPIC_API_KEY` or `CLAUDE_CONFIG_DIR` need
an `Environment=` line there too. A restart ends every terminal and session.

## 3. Serve

The service runs `flockdeck serve`, which listens on 127.0.0.1 only and opens
no port to the network. Check it:

```sh
systemctl --user status flockdeck
journalctl --user -u flockdeck
```

The page address that `serve` prints holds an access token, so the unit
discards standard output to keep it out of the journal.

With no systemd, run `flockdeck serve` yourself inside something that outlives
your SSH session, such as tmux. If you redirect its output to a file, the token
goes into the file.

## 4. Turn on remote access

With Flockdeck running:

```sh
flockdeck remote enable
flockdeck remote status
```

`status` says `connected` once Flockdeck has reached the relay. Both commands
end with the remote page's address and, in a terminal, its QR code: scan it
to open the remote page on your phone.

The first time, the relay needs a verified email address to create an
account, and `enable` prints three steps and then waits:

1. Open the address it prints, on any device with a browser, and type your
   email address there.
2. Open the link the relay emails you.
3. Enter the confirmation code `enable` printed, on the page that opens.

`enable` finishes by itself once the relay has verified the address. It prints
how long it will wait. Ctrl+C cancels it and registers nothing. A second machine joins the same account with a join code instead and
needs no email (see below). While it waits, Settings, "Remote and account"
shows the same three steps.

A relay that wants a join code or an invite reads it from the command's
environment: `FLOCKDECK_REMOTE_JOIN` (a code from a machine already on your
account) or `FLOCKDECK_REMOTE_INVITE`. Set it for the one command:

```sh
FLOCKDECK_REMOTE_JOIN=... flockdeck remote enable
```

The `flockdeck remote` commands find Flockdeck through
`~/.config/flockdeck-ide`, or `$XDG_CONFIG_HOME/flockdeck-ide`. If your shell
sets `XDG_CONFIG_HOME` and the service does not, they will not find each other.

## 5. Pair a device

In an SSH or console shell, not a terminal inside Flockdeck:

```sh
flockdeck remote pair
```

Scan the QR code it prints with your phone, or open the link on your laptop
or phone. It works once, for 10 minutes. Name the device. It shows a 40 digit
safety code.

## 6. Verify it

```sh
flockdeck remote verify
```

Compare the two codes. `verify` needs a terminal for its input. Answer `y` only
if every digit matches; anything else refuses the device and removes it. A
verified device is Watch: it can see your sessions. To make it an Owner, which
can type, change files and commit:

```sh
flockdeck remote role "Work laptop" owner
```

`pair`, `verify`, `role`, `remove`, `delete-account`, `notices --seen`,
`email-pairing on` and `enable --client-origin` refuse to run inside Claude
Code. `flockdeck remote list` shows the devices and
`flockdeck remote revoke <device>` revokes one. A device is named by its name
or its id, as `list` shows.

## 7. Sign in to Claude

In the browser on the paired Owner device, type the path of a project on the
machine in the first screen's folder box, or press Choose folder... to pick
it. A terminal needs an open project. Then open a
terminal in the bottom dock and run `claude`:

1. Open the address it prints in the browser on your own device.
2. Sign in with your own plan.
3. Paste the code back into the terminal.

`claude setup-token` or an API key also work. An `ANTHROPIC_API_KEY` set for
the service overrides a subscription sign-in. Claude asks you to trust each new
folder, in the same terminal. Flockdeck never asks for your Claude password.

## In a container

`ide/deploy/Dockerfile` builds an image of Flockdeck and `ide/deploy/helm/flockdeck-ide-host`
installs it. The image opens no port, so turn remote access on and pair from a
shell in the container:

```sh
docker build -f ide/deploy/Dockerfile -t flockdeck-ide-host .
docker run -d --name flockdeck -v flockdeck-home:/home/flockdeck flockdeck-ide-host
docker exec -it flockdeck bash -c 'curl -fsSL https://claude.ai/install.sh | bash'
docker exec -it flockdeck claude auth login
docker exec -it flockdeck flockdeck remote enable
docker exec -it flockdeck flockdeck remote pair
docker exec -it flockdeck flockdeck remote verify
```

With the chart, use `kubectl exec -it deploy/<release>-ide-host --` in place of
`docker exec -it flockdeck`. The home volume holds the state, the keys, Claude
and your projects. A restart ends the running sessions.

## Published hashes of the browser client

If you host the browser client yourself, publish the hashes of your build so
that others can check it:

```sh
cd ide/web
FLOCKDECK_RELAY=wss://relay.example npm run build:remote
npm run -s hash:remote > hashes.txt
npm run -s hash:remote -- hashes.txt   # after a second build: does it match?
```

## Your own relay

A relay of your own needs a browser client built for it, hosted on its own
origin, and the relay run with `-ide-client-origin` set to that origin. Build
the client with `make web-remote RELAY=wss://relay.example`, then point Flockdeck
at both:

```sh
flockdeck remote enable --relay https://relay.example --client-origin https://app.relay.example
```

The relay address must be https, except on loopback. Devices paired under
another client origin have to pair again.
[Connecting to your relay](/self-hosting/connecting-desktops.html) has more.

## Update and remove

To update, download and check the new archive, unpack it and run
`sh install.sh flockdeck` again, then `systemctl --user restart flockdeck` when
no session is busy.

To remove it:

```sh
flockdeck remote disable
systemctl --user disable --now flockdeck
rm ~/.config/systemd/user/flockdeck.service ~/.local/bin/flockdeck
```

Device records and keys stay in `~/.config/flockdeck-ide` until you delete it.
