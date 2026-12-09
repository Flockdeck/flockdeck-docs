# Install

Flockdeck is one host per user, `flockdeck serve`, with a browser page and an
optional desktop window, `flockdeck-app`. You need git and Claude Code 2.1.269
or later (2.1.336 for Allow and Deny). The programs are not code signed.

Downloads are the GitHub releases tagged `ide-v*`, marked as pre-releases:
<https://github.com/Flockdeck/flockdeck/releases>. The current one is
`ide-v0.1.1`. [First run](first-run.md) lists the file for each system and
how to check it against `checksums.txt`. To build it yourself, see the end of
that page, or [a machine with no screen](headless.md).

## Windows

Run `flockdeck_ide-vX.Y.Z_windows_installer.exe`. It installs for you only, in
`%LOCALAPPDATA%\Programs\Flockdeck IDE`, and adds a Start menu entry. Windows
warns that the publisher is unknown. Or unpack the zip for your processor
(amd64 or arm64) anywhere.

## Linux

Install the `.deb` or `.rpm`. To keep the host running:

```sh
systemctl --user enable --now flockdeck
loginctl enable-linger "$USER"
```

The desktop window needs GTK 4 and WebKitGTK 6.0. The host does not.
A copy installed by a package is updated by the package manager.

## macOS

Unpack the zip. The programs are not signed or notarised, so macOS blocks the
first run until you allow it in System Settings, under Privacy & Security.

## Coming from the old app

Nothing is migrated. The new host does not read or delete the old app's data.
Pair devices again. Earlier Claude conversations can be resumed. Both programs
are called `flockdeck`, so keep them in different folders.
