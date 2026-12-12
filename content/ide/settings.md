# Settings

Settings is the top one of the icons at the bottom left, above Problems, TODO,
Bookmarks, Tests, Debug, Search and the terminal. Ctrl+, (Cmd+, on a Mac) opens it too. Changes save at once. Most settings
are the host's, the same on every device. On a Watch device those pages
start with "You can see these settings for *computer*. Only an Owner device
can change them." Notifications, the layout, and screen reader mode in
Terminal, are each device's own, and a Watch device changes them too.

"Search settings", above the list of sections, narrows the list to the
sections with a setting whose name has what you type, and lists each
setting found under its section as a link of its own, up to four, then how
many more. It finds a keyboard shortcut by its action too, such as Go to
symbol, and opens Keys on its row. It finds the names and headings each page
shows, and other words for a setting: theme finds Accent, keybindings finds
Keyboard shortcuts, and format on save finds the project's reformat setting.
Pick a setting, or press Enter for the first, and the page opens on it, marks
it a moment and puts the focus on it. Within a page, the settings most people
change come first.

General, Editor, Terminal, Keys and Live templates say at the top that they
are kept for every project, and This project that it is kept for that project alone.
On General and Terminal, Layout and Screen reader mode say they are kept on
this device, so each device has its own.

| Section | What is there |
| --- | --- |
| General | The accent colour; resetting the layout; whether Flockdeck starts when you sign in; whether to ask before starting a session when memory is low; and how long [local history](editor.md#local-history) keeps versions and how much space it takes. |
| Editor | Fold markers, sticky lines and inlay hints; the [TODO](editor.md#todo) words; and where js-debug is. |
| Terminal | The terminal's font size, cursor, scrollback and screen reader mode. |
| Keys | The [keyboard shortcuts](keys.md). |
| This project | For the open project, kept by the host for every device: the model for new sessions (Claude's own default is the model Claude Code picks for your account, or the one its own settings name, and sessions already running keep theirs), whether to ask before a session starts a helper, whether saving a file reformats it with the language server, and whether saving a file runs the latest tests again. With no project open, it has Open a project. |
| Live templates | Your [live templates](editor.md#live-templates), and the editor's own. |
| Claude and API keys | The Claude Code sign-in and update, and API keys. |
| Notifications | Notices in the page and from the browser, or in the desktop app from the system, when a session waits or finishes its turn or a helper finishes, and push to paired devices. "Notifications" in the status bar also lists the last 30 notices the window showed. |
| Remote and account | Remote access, an optional join code or invite, your relay account and billing, the [desktops on the account](pairing.md#desktops-on-your-account), a join code for another desktop, [deleting the account](pairing.md#deleting-the-account), and at the end the relay, which you change only for one you host. |
| Devices | "Pair a device", paired devices and their roles, and whether a device can pair by email. |
| Audit log | Changes to paired devices, and who made them. |
| Updates | The version, "Check now", "Check once a day", "Install a version" and "Restart Flockdeck". At the computer only, under "This computer": "Detach" and "Quit Flockdeck". |
| Help and logs | This documentation, the version, What's new, the host's log, with its last lines folded under "Last lines of the host log", "Check this computer" and a link to install Flockdeck on another machine. |

## Screen reader mode

"Screen reader mode", in Settings, Terminal, gives a screen reader the
terminals' text as lines it can read. Each device keeps its own, so turning
it on for your screen reader changes nothing on another device. Before
v1.0.14 it was one setting for every device; the host drops the old setting
from its settings file the first time it starts.

## Updates and restart

When Updates cannot read the version, it says "Could not read the version and
updates", with the reason and Try again.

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
the same from a terminal. A paired Owner device can turn it off, and only the
computer itself can turn it on. [First run](first-run.md#start-at-sign-in)
says where each system keeps the entry.

## Check this computer

"Check this computer", in Help and logs, checks the host's computer as
`flockdeck doctor` does: Claude Code, git, the host, start at sign-in, the
relay, disk space, updates, and each project's folder and language servers.
Each line says OK, Warning or Problem, and what to do about each warning and
problem. [Troubleshooting](troubleshooting.md#check-this-computer) lists the
checks. A Watch device does not show it.
