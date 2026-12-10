# Install

Flockdeck runs as one host per user, `flockdeck serve`, which you open in a
browser or in the desktop window, `flockdeck-app`. It needs git and Claude Code
2.1.269 or later (2.1.336 or later for Allow and Deny on permission requests).

Downloads are on the [GitHub releases page](https://github.com/Flockdeck/flockdeck/releases).
The current release is `v1.0.3`. [First run](first-run.md) lists the file for
each system and shows how to check it against `checksums.txt`. To build it
yourself, see the end of that page, or [a machine with no screen](headless.md).

## Windows

Run `flockdeck_v1.0.3_windows-installer.exe`. It installs for you only, in
`%LOCALAPPDATA%\Programs\Flockdeck IDE`, and adds Flockdeck to the Start menu.
If Windows says the publisher is unknown, click More info, then Run anyway. You
can also unpack the zip for your processor (amd64 or arm64) into any folder.

## Linux

Install the `.deb` or `.rpm`. The package is `flockdeck-ide`. It conflicts
with the old app's `flockdeck` package, so remove that first. To keep the host
running:

```sh
systemctl --user enable --now flockdeck
loginctl enable-linger "$USER"
```

The desktop window needs GTK 4 and WebKitGTK 6.0. The host does not. Update a
copy installed from a package with the package manager.

## macOS

Unpack the `.tar.gz` or `.zip`. The first time you open `flockdeck`, macOS
blocks it until you allow it in System Settings, under Privacy & Security.
[First run](first-run.md#macos) has the steps.

## Coming from the old app

[Updating from the desktop app](updating.md) lists what moves across and how to
go back. Your earlier Claude conversations can be resumed. Both programs are
called `flockdeck`, so keep them in different folders if you keep both.
