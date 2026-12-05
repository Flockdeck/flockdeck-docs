# Troubleshooting

The log is under Settings, "Help and logs": "Open" shows it and it can be
downloaded. The file is `logs/host.log` in the state directory:
`%AppData%\flockdeck-ide` on Windows, `~/.config/flockdeck-ide` on Linux.

| Problem | What to do |
| --- | --- |
| "Open the address Flockdeck printed" | The page has no token. Use the address `flockdeck serve` printed, or open `flockdeck-app`. |
| `serve` says a host is already running | One host runs per user. Use the one that is running. |
| `flockdeck remote` cannot find the host | The command and the host use different config directories. Check `XDG_CONFIG_HOME`. |
| Remote shows "Not connected to the relay" | Read the reason shown with it. A relay that requires a join code refuses this version. |
| "This copy cannot be replaced" on update | It was installed by a package. Update it with the package manager. |
| "Update failed" | Nothing was changed. Press "Check now" and try again. |
| Claude is not found | Add its directory to the PATH of whatever starts the host. |
