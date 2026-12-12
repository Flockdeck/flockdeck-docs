# Settings

Settings is the top one of the icons at the bottom left, above Problems, TODO,
Bookmarks, Tests, Debug and the terminal. Ctrl+, (Cmd+, on a Mac) opens it too. Changes save at once and the host keeps them. A Watch device can only
read them.

"Search settings", above the list of sections, narrows the list to the
sections with a setting whose name has what you type, and names those
settings under each section. Enter opens the first.

| Section | What is there |
| --- | --- |
| General | Whether Flockdeck starts when you sign in, accent colour, shortcuts, the editor's fold markers, terminal font size, scrollback, cursor and screen reader mode, how long [local history](editor.md#local-history) keeps versions and how much space it takes, and the [TODO](editor.md#todo) words. |
| This project | For the open project, kept by the host for every device: the model for new sessions, whether to ask before a session starts a helper, format on save, and whether saving a file runs the latest tests again. |
| Live templates | Your [live templates](editor.md#live-templates), and the editor's own. |
| Claude and API keys | The Claude Code sign-in and update, and API keys. |
| Notifications | Notices in the page and from the browser, or in the desktop app from the system, when a session waits or finishes its turn or a helper finishes, and push to paired devices. "Notifications" in the status bar also lists the last 30 notices the window showed. |
| Remote and account | Remote access, the relay, an optional join code or invite, a join code for another desktop, pairing, your relay account and billing, the [desktops on the account](pairing.md#desktops-on-your-account), and [deleting the account](pairing.md#deleting-the-account). |
| Devices | Paired devices and their roles. |
| Audit log | Changes to paired devices, and who made them. |
| Updates | The version, "Check now", "Install a version", "Check once a day" and "Restart Flockdeck". At the computer only: "Detach" and "Quit Flockdeck". |
| Help and logs | This documentation, the version, What's new, the host's log and a check of the host's computer. |

## Updates and restart

Nothing installs by itself. "Install and restart" downloads the update, checks
its signature and restarts. A restart ends any turn in progress. When
Flockdeck is back, it starts the sessions and helpers that were running again,
one at a time, each resuming its conversation. "Wait until idle" restarts once
no session is working.

"Detach" closes the window and leaves sessions running. "Quit Flockdeck", then
"Quit", stops the host and its sessions. The sessions running then start again
the next time Flockdeck starts.

## What's new

After an update, the first window to connect on each device shows a notice
that Flockdeck is updated, with "Read" and "Dismiss". "Read" opens the notes
of the new version in a tab. The notice shows once for each version on each
device, and not at all on a first install. "What's new", in Help and logs,
opens the same notes at any time. On the phone they are under More, "What's
new".

## Startup

"Start Flockdeck when you sign in", in General, is on from the first start. The
host then starts in the background, with no window, each time you sign in to
the computer, and the sessions that were running start again. Turning it off
removes the entry the system starts; `flockdeck autostart on|off|status` does
the same from a terminal. A paired device can turn it off, and only the
computer itself can turn it on.

## Check this computer

"Check this computer", in Help and logs, checks the host's computer as
`flockdeck doctor` does: Claude Code, git, the host, start at sign-in, the
relay, disk space, updates, and each project's folder and language servers.
Each line says OK, Warning or Problem, and what to do about each warning and
problem. [Troubleshooting](troubleshooting.md#check-this-computer) lists the
checks. A Watch device does not show it.
