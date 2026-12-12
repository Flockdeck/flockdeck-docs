# Troubleshooting

The host's log is under Settings, "Help and logs". The file is `logs/host.log`
in the state directory: `%APPDATA%\flockdeck-ide` on Windows,
`~/.config/flockdeck-ide` on Linux and
`~/Library/Application Support/flockdeck-ide` on macOS.
[First run](first-run.md#troubleshooting) has more on starting the host.

## Check this computer

`flockdeck doctor` checks the computer Flockdeck runs on and prints a line for
each check, marked `ok`, `warn` or `fail`. Under each warn and fail is what to
do. It exits 1 when a check fails. It looks at:

- Claude Code: that it is installed, that it is 2.1.269 or later, and that it
  is signed in or has an API key, when Claude Code says.
- git, and its version.
- The host: whether it is running, and on which port.
- The data folder: that the host can write to it, that other users cannot open
  it on macOS and Linux, and the free space on its drive. Less than 5 GB is a
  warn and less than 1 GB a fail.
- Start at sign-in: whether it is on.
- The relay, when remote access is on: how long it takes to answer, and this
  computer's clock against the relay's. A clock more than a minute off is a
  warn, and more than five minutes a fail.
- Updates: the version, whether a later release is out, and whether one is
  downloaded and waiting to be installed.
- Each project: whether its folder is there, whether it is a git repository or
  a folder of repositories, whether an API key is saved for it, and the
  language server for each language it holds.

`flockdeck doctor --json` prints the same report as JSON, to send to support.
The relay is the only computer it asks over the network, and only when remote
access is on. The report has folder paths and project names, and no token,
credential or account email.

"Check this computer", in Settings > Help and logs, shows the same report for
the host's computer, marked OK, Warning or Problem. Only an Owner device shows
it.

## Common problems

| Problem | What to do |
| --- | --- |
| "Open the address Flockdeck printed" | The page has no access token. Use the address `flockdeck serve` printed, or run `flockdeck` with no command, which opens the page with its token. |
| `serve` says a host is already running | One host runs per user. Run `flockdeck` with no command to open it, or stop it first. |
| `flockdeck remote status` says "Remote access is off, or the host is not running" while it is on | The command and the host use different config directories. Set `XDG_CONFIG_HOME` the same for both. |
| Remote shows "Not connected to the relay" | Read the reason shown with it. If the relay wants a join code or an invite, enter it when you turn remote access on. |
| The desktop says "Sign in again to reach *name* from your devices" | The relay no longer accepts this desktop's sign-in, as after the relay is restored from a backup. Press Sign in again and confirm your email address. Paired devices connect again by themselves, without pairing again. |
| A phone or browser says "*name* isn't available right now" | The desktop turned the device away, as while it signs in to the relay again. The device keeps trying, every 30 seconds after the first two minutes, and connects by itself once the desktop is back. From two minutes on it also offers Forget *name*. |
| A phone or browser says "Flockdeck Remote's trial or subscription has ended for this account" | Subscribe in Flockdeck on the desktop, under Settings > Remote and account. The device connects again by itself. |
| "this copy cannot be replaced" on update | Flockdeck cannot write to its own folder, as with a copy a package manager installed. Update it the way it was installed. |
| The file tree says "... is not there any more" | The project's folder was moved or deleted. Put it back, or close the project from Projects and open it where it is now. |
| "Update failed" | Nothing was changed. Press "Check now" and try again. |
| "this folder's .git file points to a network location, so Flockdeck does not run git here" | Flockdeck doesn't run git in a folder whose .git file points to a network location. Work in a checkout whose repository is on this computer. |
| "Claude Code was not found on PATH" | Install Claude Code, or add its directory to the PATH of whatever starts the host, then restart the host. The host reads PATH once, when it starts. |
