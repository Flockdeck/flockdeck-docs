# Install

Flockdeck runs as one host per user, `flockdeck serve`, which you open in a
browser or in the desktop window, `flockdeck-app`. It needs git and Claude Code
2.1.269 or later.

The latest release's files are linked from the install section of
<https://flockdeck.ai/#install>, and every release is on the
[GitHub releases page](https://github.com/Flockdeck/flockdeck/releases).
[First run](first-run.md) lists the file for each system and shows how to check
it. To build it yourself, see the end of that page, or
[a machine with no screen](headless.md).

The install scripts download the latest release, check it against its
checksums and install it in your user folder: `~/.local/bin` on Linux,
`~/Applications/Flockdeck.app` on macOS with a link to its host in
`~/.local/bin`, and `%LOCALAPPDATA%\Programs\flockdeck` on Windows, which the
script adds to your PATH.

```sh
curl -fsSL https://flockdeck.ai/install.sh | sh
```

```powershell
irm https://flockdeck.ai/install.ps1 | iex
```

## Windows

Run `flockdeck_windows-installer.exe`. It installs for you only, in
`%LOCALAPPDATA%\Programs\Flockdeck IDE`, and adds Flockdeck to the Start menu.
If Windows says the publisher is unknown, click More info, then Run anyway. You
can also unpack the zip for your processor (amd64 or arm64) into any folder.

## Linux

Install the `.deb` or `.rpm`. The package is `flockdeck-ide`. To keep the host
running:

```sh
systemctl --user enable --now flockdeck
loginctl enable-linger "$USER"
```

The desktop window needs GTK 4 and WebKitGTK 6.0. The host does not. Update a
copy installed from a package with the package manager.

## macOS

Unpack the `.zip` and move `Flockdeck.app` to Applications. The first time you
open it, macOS blocks it until you allow it in System Settings, under Privacy &
Security. [First run](first-run.md#macos) has the steps, and how to run the
host inside it from a terminal. The app has to run from its bundle for
notifications, the dock badge and the menu-bar icon.
