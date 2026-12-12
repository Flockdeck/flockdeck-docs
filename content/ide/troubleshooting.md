# Troubleshooting

The host's log is under Settings, "Help and logs". The file is `logs/host.log`
in the state directory: `%APPDATA%\flockdeck-ide` on Windows,
`~/.config/flockdeck-ide` on Linux and
`~/Library/Application Support/flockdeck-ide` on macOS.
[First run](first-run.md#troubleshooting) has more on starting the host.

| Problem | What to do |
| --- | --- |
| "Open the address Flockdeck printed" | The page has no access token. Use the address `flockdeck serve` printed, or run `flockdeck` with no command, which opens the page with its token. |
| `serve` says a host is already running | One host runs per user. Run `flockdeck` with no command to open it, or stop it first. |
| `flockdeck remote status` says "Remote access is off, or the host is not running" while it is on | The command and the host use different config directories. Set `XDG_CONFIG_HOME` the same for both. |
| Remote shows "Not connected to the relay" | Read the reason shown with it. If the relay wants a join code or an invite, enter it when you turn remote access on. |
| A phone or browser says "Flockdeck Remote's trial or subscription has ended for this account" | Subscribe in Flockdeck on the desktop, under Settings > Remote and account. The device connects again by itself. |
| "this copy cannot be replaced" on update | Flockdeck cannot write to its own folder, as with a copy a package manager installed. Update it the way it was installed. |
| The file tree says "... is not there any more" | The project's folder was moved or deleted. Put it back, or close the project from Projects and open it where it is now. |
| "Update failed" | Nothing was changed. Press "Check now" and try again. |
| "Claude Code was not found on PATH" | Install Claude Code, or add its directory to the PATH of whatever starts the host, then restart the host. The host reads PATH once, when it starts. |
