# First run

How to install a release of Flockdeck, start it and try each part once. To
build it yourself, see [build from source](#build-from-source) at the end.
[Your first hour](first-hour.md) follows one piece of work from a folder to a
merged branch, with a helper, a review and a phone.

## What you need

- git. Version 2.43 works.
- Claude Code 2.1.269 or later on your PATH, signed in. Permission cards on
  the phone need 2.1.336 or later and Flockdeck on Windows.
  Sessions on a [local model or another server](settings.md#providers) need
  no sign-in.
- A browser.

## Download

The latest release's files are at `https://dl.flockdeck.ai/latest/`, under the
names below. The install section of the site, <https://flockdeck.ai/#install>,
links them and lists each one's SHA-256. Every release, with its files under
their versioned names, is on GitHub:
<https://github.com/Flockdeck/flockdeck/releases>.

Download one file for your system:

| System | File |
| --- | --- |
| Windows, Intel or AMD | `flockdeck_windows_amd64.zip` |
| Windows on Arm | `flockdeck_windows_arm64.zip` |
| Windows, installer for either | `flockdeck_windows-installer.exe` |
| macOS, Apple silicon | `flockdeck_darwin_arm64.zip` (or `.tar.gz`) |
| macOS, Intel | `flockdeck_darwin_amd64.zip` (or `.tar.gz`) |
| Debian, Ubuntu | `flockdeck_linux_amd64.deb` (`arm64` for Arm) |
| Fedora, RHEL | `flockdeck_linux_amd64.rpm` (`arm64` for Arm) |
| Other Linux | `flockdeck_linux_amd64.tar.gz` (`arm64` for Arm) |

Each holds two programs, `flockdeck`, which is Flockdeck itself, and `flockdeck-app`, the
desktop app, a window onto it, with the licence files. In the macOS archives both programs are
inside `Flockdeck.app`, beside a launch agent file. The Linux archive also
holds the headless install script and systemd unit. You can use `flockdeck` alone
with any browser.

## Check the download

Print the file's SHA-256 and compare it with the one the site's install
section lists for that file, under "SHA-256 of each file".

Windows, in PowerShell:

```powershell
(Get-FileHash flockdeck_windows_amd64.zip -Algorithm SHA256).Hash
```

macOS:

```sh
shasum -a 256 flockdeck_darwin_arm64.zip
```

Linux:

```sh
sha256sum flockdeck_linux_amd64.tar.gz
```

Put the name of the file you downloaded in the command. The release's
`checksums.txt`, which `checksums.txt.sig` beside it signs with the release
key, lists the same hashes under the versioned names.

## Install

Windows and macOS warn the first time you open the programs.

### Windows

The zip has no folder inside it, so unpack it into one:

```powershell
Expand-Archive flockdeck_windows_amd64.zip -DestinationPath flockdeck
cd flockdeck
.\flockdeck.exe version
```

It prints the version.

The installer puts both programs in `%LOCALAPPDATA%\Programs\Flockdeck IDE`,
for you only, and adds Flockdeck to the Start menu, which opens the desktop
app. It does not add that folder to your PATH, so give a command such as
`flockdeck serve` or `flockdeck remote` with its full path:

```powershell
& "$env:LOCALAPPDATA\Programs\Flockdeck IDE\flockdeck.exe" version
```

`install.ps1` (`irm https://flockdeck.ai/install.ps1 | iex`) installs in
`%LOCALAPPDATA%\Programs\flockdeck` instead and adds that folder to your PATH.

To run the installer again over an installed copy, first quit Flockdeck (Quit
Flockdeck in the tray icon's menu, or Settings, Updates, "Quit Flockdeck") and
close the window.

If Windows shows "Windows protected your PC" when you open the installer or
one of the programs, click More info, then Run anyway.

### macOS

Open the zip in Finder and drag `Flockdeck.app` to Applications. From a
terminal:

```sh
unzip flockdeck_darwin_arm64.zip -d flockdeck
mv flockdeck/Flockdeck.app ~/Applications/
```

Open Flockdeck from Applications or Launchpad. If macOS will not open it
because it cannot check the developer, open System Settings, then Privacy &
Security, click Open Anyway beside the message about Flockdeck, and open it
again.

`flockdeck` is inside the app. To run it from a terminal, link it onto your PATH:

```sh
mkdir -p ~/.local/bin
ln -s ~/Applications/Flockdeck.app/Contents/MacOS/flockdeck ~/.local/bin/flockdeck
```

The install script does both: it puts `Flockdeck.app` in `~/Applications` and
the link in `~/.local/bin`.

### Linux

The packages install `/usr/bin/flockdeck`, `/usr/bin/flockdeck-app` and a
systemd user unit, and start nothing.

```sh
sudo apt install ./flockdeck_linux_amd64.deb
```

```sh
sudo dnf install ./flockdeck_linux_amd64.rpm
```

From the tar.gz:

```sh
mkdir flockdeck
tar -xzf flockdeck_linux_amd64.tar.gz -C flockdeck
cd flockdeck
./install.sh --no-service ./flockdeck
```

`install.sh` copies `flockdeck` to `~/.local/bin/flockdeck`, and `flockdeck-app`
beside it when the archive holds one; `--no-app` skips the window. Without
`--no-service` it also installs and starts the systemd user unit. For that, see
[a machine with no screen](headless.md). The desktop app needs GTK 4 and
WebKitGTK 6.0; Flockdeck does not.

## Start

Open Flockdeck from the Start menu or Applications, or run `flockdeck` with
no command (`.\flockdeck.exe` in the folder you unpacked on Windows). It
starts Flockdeck if none is running and opens the desktop app, or your browser
on Flockdeck's page when the desktop app is not installed. Nothing needs
copying.

To run Flockdeck in a terminal yourself, as on a server, use `flockdeck serve`
(`.\flockdeck.exe serve` on Windows). It prints one line in that terminal:

```
Flockdeck is at http://127.0.0.1:63942/#token=7a898b06...
```

Open that whole address in your browser. The port and the token change each
time Flockdeck starts.

Closing the desktop app's window leaves Flockdeck running, and the app in the
tray (see [The desktop app](#the-desktop-app)).

The part after `#` is the access token. Anyone on this machine who has it can
use your sessions and terminals, so treat it like a password: don't paste it
into chats or issues, and don't redirect Flockdeck's output to a file other
people can read. Flockdeck started again prints a new token. A window, or the
phone page, that still has the old one asks for the new address: paste it
and press Connect.

Flockdeck listens on 127.0.0.1 only. `--addr 127.0.0.1:8080` picks a fixed port.
It refuses an address other machines could reach.

## Try it

1. Open a project. The first screen says "Open a project": a project is a
   folder of code, usually a git repository, that sessions work in. Press
   Choose folder...: the desktop app opens your system's folder dialog, and
   a browser or the phone lists the machine's folders, starting at your
   home folder. Click a folder to go into it, then press Choose this folder.
   You can also type the full path in the box (screen readers call it
   "Folder path") and press Enter. `~` stands for your home folder, as in
   `~/code/app`. A folder that will not open is named as the machine read
   it, with what to do, such as "there is no folder at *path*. Check the path,
   or use Choose folder... to pick it". Projects you closed are listed below the box, with Reopen.
   Connect to another machine, on the same screen, opens app.flockdeck.ai in
   your browser.

   When Claude Code is not installed on the machine, or not signed in, the
   first screen says so above the box, with the fix: Install Claude Code,
   which opens its install page, or Sign in. Check again asks once more
   after you fix it. New session and the phone's Start say the same.

   The file tree shows on the left, and files with uncommitted changes say
   "changed". The middle says "No sessions in demo" (your folder's name) with
   New session, Resume when the folder has an earlier Claude conversation,
   and what a new session gets in this folder: its
   own branch and worktree in a git repository, a branch of the repository
   you pick in a folder of several, or the folder itself when it is not a
   repository. Until a project is open, the tool window buttons that need
   one say "Open a project first". The project's name at the top left opens a
   menu, and its Projects lists your projects with Rename... and Close, and
   the ten closed most recently with Reopen. The notice after Close has Undo. Opening a
   closed project's folder again brings back its sessions.

2. Open a file. Click a file in the tree. It opens in a tab with line
   numbers and syntax colours. Changed lines have a mark in the margin.

3. Start a session. Click "+ New session" at the top right. "New worktree"
   (a new branch in its own folder) is selected first, with the branch name
   `session-1` filled in, or the next number no branch has yet. Change it if
   you like, then press Start session. First message is optional: left
   empty, Claude starts and waits for you in its terminal. Options, closed
   at first, holds the session's name, role, model, permission mode and
   effort, and says which are set; each permission mode says what it lets
   Claude do. To work in the project folder itself, pick the button named after the project
   and "(shared)", then Start session. The form shows the exact `claude`
   command it will run. The session opens in a tab with Claude's terminal, and
   its state ("working", "waiting", "finished") shows on the tab.

4. Answer a permission request. When Claude asks to run a tool, the tab shows
   "waiting: Bash" (or the tool's name) and the status bar says "1 session
   waiting". In the desktop layout you answer in the session's terminal as
   usual. On a phone the page uses the [phone layout](phone.md), and "Needs
   you" lists the session. When Flockdeck runs
   on Windows, opening it shows a card with the command and Allow and Deny.
   Allow sends the answer to Claude straight away. Answer within 10 minutes.
   After that Claude keeps asking in the terminal, and the card says "Timed
   out".

5. Look at changes. Alt+3 opens Changes: each changed file with a tick box
   and a Revert link, a commit message box, and Review, Git log, Fetch, Pull
   and Push buttons. Click a file's name for a side-by-side diff against HEAD. The
   Commit button counts the ticked files ("Commit 2") and stays grey until
   there is a message.

6. Make a worktree and merge it. Alt+4 opens Worktrees. Type a branch name
   and press Enter, or click Create worktree. The new folder is made next to your project,
   named `<project>-<branch>`. Work in it (start a session there, or make your
   own commits), then click Review on its row. The left column shows "Merge
   *branch* into main" with Merge... and Ask for changes..., and a "Confirm merge" pane
   shows the commit count and files, with the same card and its checks.
   Merge... opens a dialog with the exact commit and the commit it goes into;
   Merge does it, and Fast-forward is there too when the branch can
   fast-forward. "Remove the worktree and its branch after merging", in the
   same dialog, is off at first. When every session in the worktree has
   finished its turn, it reads "End *session*, then remove the worktree and
   its branch after merging", and ends them before removing it; a session
   still working or waiting keeps the worktree. If main has uncommitted changes the card
   says "Blocked: main has uncommitted changes" until you commit or revert
   them. After a merge the card says "Merged as *commit*", and Remove
   worktree... removes the merged worktree. A commit made outside the IDE, in any of the project's
   folders, shows in Worktrees within a few seconds: a merged branch with a new
   commit says "clean" again, not "merged".

   Worktrees also forecasts conflicts: when git predicts that a worktree's
   work will not merge cleanly with another's, or with the project folder's
   branch, its row says which and in how many files. So does the row of each
   session working there, in Sessions, as "Predicted to conflict with main in
   2 files." Click that line, or choose Show the conflict forecast in the
   session's menu, to open Worktrees. The status bar counts the predicted
   conflicts, as "1 predicted conflict", and clicking it opens Worktrees too.
   It also counts the worktrees Flockdeck made that no session runs in, such
   as a helper's that ended without merging, as "1 worktree with no session",
   and opens Worktrees, where each can be merged, removed or discarded.
   Worktrees you made yourself are not counted.

   Each row's State says how many commits its branch is behind main, and
   marks it stale at 20 or more. "Rebase onto main" replays the branch's
   commits on top of main. With a session running in the worktree it asks a
   second time, since the files change under the session. The Merge column
   says whether the branch merges into main cleanly now ("merges cleanly
   now", or "conflicts with main: rebase it first"), and which other branches
   would need a rebase once it lands. Above the table, Worktrees names the
   branches that can land first without breaking another. Remove... on a
   row deletes the worktree's folder and names the ignored files, which git
   does not keep, that go with it. For a merged branch it offers "Remove with
   branch", or "Remove, keep branch". "Remove N merged...", beside Create
   worktree, removes every merged worktree at once.

7. Usage. Click Usage at the top right. It lists each session's context,
   cost, CPU and memory, and has one switch, "Read limits from the status
   line". Limits show for Pro and Max sign-ins, and with an API key only
   cost shows, for sessions started or restarted after you turn it on.

8. Settings. Settings is the top one of the icons at the bottom left, above
   Problems, TODO, Bookmarks, Tests, Debug, Search and the terminal. Its
   sections are General, Editor, Terminal, Keys, This project, Live templates,
   Claude and API keys, Providers,
   Notifications, Remote and account, Devices, Audit log, Updates, and Help
   and logs. You can change the shortcuts here.

9. Shortcuts. F1 opens the list of keyboard shortcuts. Shift twice, or
   Ctrl+P, searches files, sessions, actions, settings and symbols. Alt+1 to Alt+5 open Files,
   Sessions, Changes, Worktrees and Team; Alt+0 shows or hides the terminal;
   Alt+J and Alt+K jump to the next and previous session that needs you, and
   Alt+Shift+J and Alt+Shift+K to the next and previous session.
   [Keyboard shortcuts](keys.md) has the Mac keys.

## Remote access

`flockdeck remote enable`, or Settings, "Remote and account", turns remote
access on. The first time, Settings opens the relay's page in your browser and
shows a confirmation code; the command prints both. Enter your email address
on that page, open the link the relay emails you, and enter the code on the
page that opens. Flockdeck then
finishes by itself. [A machine with no screen](headless.md#4-turn-on-remote-access)
has the steps, and [pairing and roles](pairing.md) covers adding a phone or
another browser.

## Subscribe

Turn remote access on once, so that this machine has an account at the
relay. Then open Settings, "Remote and account", and press Billing on the Plan
row. The subscribe page opens in your browser, or your billing page if you
already subscribe. On a paired device it opens in a new tab there. Each link
works once, for ten minutes, so press Billing again for another visit.

With `FLOCKDECK_NO_OPEN` set for Flockdeck, Billing on this machine opens
nothing and says so.

## Updates

Once a day Flockdeck checks for a newer release. It tells you and installs
nothing: use Settings, Updates, or `flockdeck update`. A download is checked
against the release signature before it is installed. Installing restarts
Flockdeck, and the open sessions start again once it is back.

To stop the daily check, turn it off in Settings, Updates, or set
`FLOCKDECK_UPDATE=off` for Flockdeck. The variable also stops Flockdeck fetching
a missing desktop app. "Check now", "Install and restart" and
`flockdeck update` still work.

## Start at sign-in

Flockdeck starts in the background when you sign in to the machine, with no
window, and the sessions that were running start again. The first start of the
Flockdeck sets this up for your user, with no administrator rights: an entry in the
current user's Run key on Windows, a LaunchAgent in `~/Library/LaunchAgents`
on macOS, and an entry in `~/.config/autostart` on Linux. Each later start
points the entry at the program that is running, so moving Flockdeck, such as
from Downloads or out of a disk image, keeps it starting at sign-in. On Linux,
turning Flockdeck off in the system's own startup settings turns this setting
off too. On Windows so does turning it off in Task Manager's Startup apps, and
turning the setting on turns it on there again.
Turn it off in Settings, General, "Start Flockdeck when you sign in", or with
`flockdeck autostart off`. `flockdeck autostart on` turns it back on, and
`flockdeck autostart status` says which it is. Only the machine itself can
turn it on; a paired device can turn it off. Reinstalling on Windows keeps
the setting as it was.

On a Mac, a LaunchAgent you installed yourself under Flockdeck's name, such as
the one for a Mac with no screen, is left as you wrote it. The setting shows
as on, and turning it off says how to remove the LaunchAgent.

With the desktop app installed, sign-in starts the app in the tray with no
window, and the app starts Flockdeck. With only Flockdeck installed, sign-in
starts Flockdeck by itself.

On Linux with the systemd user unit enabled (see [headless.md](headless.md)),
the unit starts Flockdeck at sign-in and no autostart entry is written. The
unit is a service, so it starts Flockdeck alone, without the desktop app or
its tray; open the app to get them. Turn the unit off with
`systemctl --user disable flockdeck`.

## The desktop app

The desktop app puts an icon in the Windows notification area, the macOS menu
bar, or a Linux desktop's tray where the desktop has one. The icon has a
waiting mark while a session needs you, and on a Mac the number of them beside
it. Click it to open the window (on a Mac, click it for its menu). Its menu
has:

- Open Flockdeck
- Restart to update, after an update, until the app has restarted
- under "Needs you", each session that needs you, which opens that session
- Pair a device, which opens Settings at "Devices", or at "Remote and
  account" while remote access is off
- Start at sign-in, the same setting as in Settings, General
- Quit Flockdeck, which asks first and says what quitting stops

While Flockdeck is not running, the menu says so and offers only Open
Flockdeck and Quit Flockdeck.

Closing the window leaves the app in the tray, and Flockdeck and its sessions
running. The first time, a notification says "Flockdeck is still running"
and "It stays in the tray to tell you when a session needs you. Quit it from
there." (the menu bar on a Mac). Open Flockdeck again, from the tray, the
Start menu or the dock, and the window comes back. Starting the app while it
runs shows its window.

The window opens where it was last, maximised or not, also after a restart.
If that screen has gone, it opens in the middle of the main screen at a size
that fits it.

If Flockdeck does not start, the window says "Flockdeck did not start",
with the error, and "Flockdeck keeps trying to start it, and this
window shows Flockdeck as soon as it does." Without a state folder to start
it from, it says "Start Flockdeck again once that is put right."

If Flockdeck stops and the app cannot start it again, a system notification
says "Flockdeck stopped and could not be started again", with why and when it
tries again, also with the window closed. The app waits longer after each
failed start, up to 5 minutes. A copy of Flockdeck run from the temporary
folder, such as a build being tried, leaves starting at sign-in alone.

If Flockdeck has not answered for 2 minutes, the tray offers "Restart
Flockdeck…" and a notification, "Flockdeck is not answering", says so once,
with how many sessions will stop and resume. Restart asks first, "Restart
Flockdeck?", with Cancel as the default. The app ends only the Flockdeck that
stopped answering, and if it answered or another took its place meanwhile,
leaves it running. Flockdeck is never ended without your asking.

The taskbar button on Windows and the dock icon on a Mac show how many
sessions need you.

When a session waits, the app shows a system notification if the window is not
in front, and with the window closed. Clicking it opens the session. "Also when
a session finishes its turn", in Settings, Notifications, adds one for a
session that finishes. A notification says only that something needs you, as
it can show on a locked screen. Turn them off with "System notification" in the
same place, where Send test sends one. On a Mac, allow them the first time
macOS asks.

On a Mac the app has a menu bar. The Flockdeck menu has Settings (Cmd+,),
Pair a device... and Quit Flockdeck (Cmd+Q), View has the tool windows and
Split right, and Go has the rest of the [shortcuts](keys.md), each with the
keys Settings gives it. File, Edit and Window are the usual ones, and Cmd+W
closes the window.

An update replaces the desktop app along with Flockdeck. An app left open
through it restarts into the new version by itself: at once when its window
is closed to the tray, or once the window has been out of focus for two
minutes, and not while the page has unsaved edits, which it waits for you to
save. Restart to update, in the tray
menu, restarts it straight away, but with unsaved edits it asks first:
"Flockdeck has unsaved edits, and they will be lost. Cancel to go back and
save them." Cancel is the default. On Windows the previous version's program is
removed the next time the app starts.

## Stop

Settings, Updates, "Quit Flockdeck", then Quit. The dialog says how many
files have unsaved edits, such as "2 files have unsaved edits, which cannot be
saved once Flockdeck quits. Cancel to save them first.", and how many
sessions are busy; their current turns are lost. The sessions running then
start again, each in its conversation, the next time Flockdeck starts. The
Flockdeck exits and the page shows a "Lost connection to *machine*" box, which
says "Your sessions keep running there. If Flockdeck restarted, they start
again with it." To use
Flockdeck again, run `flockdeck serve` and open the address it prints. Started
again, it has a new token, so the old tab asks for that address. In the desktop
app, open Flockdeck again, which starts it. With Flockdeck quit, closing
the window quits the app as well.

Quit Flockdeck in the desktop app's tray menu, or Cmd+Q on a Mac, opens the
same question. When it cannot reach Flockdeck to ask, and the page has
unsaved edits, it asks the same question as Restart to update.

Ctrl+C in the window where `flockdeck serve` runs also quits Flockdeck, and so
do stopping its service, signing out and shutting down. The sessions start
again with the next Flockdeck in each case. To end a session for good, use End
session on its row.

## Reset

Everything the IDE keeps is in one folder: `%APPDATA%\flockdeck-ide` on
Windows, `~/.config/flockdeck-ide` on Linux and
`~/Library/Application Support/flockdeck-ide` on macOS. It holds open projects,
sessions, settings, the audit log, logs, device keys and the images attached to
sessions. To start again from the first screen on Windows, stop Flockdeck, then:

```powershell
Remove-Item -Recurse -Force "$env:APPDATA\flockdeck-ide"
```

Worktree folders are not in it; remove them in Worktrees or with
`git worktree remove`. Claude's own settings and sign-in are not touched.

## Commands

`flockdeck -h` lists the commands in four groups: opening and running
Flockdeck (`start`, `serve`, `autostart`), checking and updating (`doctor`,
`update`, `version`), remote access (`remote`), and the two that Claude Code
runs (`hook`, `mcp`). `flockdeck <command> -h` prints a command's flags, and
`flockdeck remote -h` lists the remote access, device and account commands.
Help goes to standard output; a mistake in a command goes to standard error
with where its help is.

Every command exits 0 when it is done, 1 when it failed and 2 when the
command was not understood. Two say more: `flockdeck doctor` exits 1 when a
check fails, and `flockdeck serve` exits 3 when Flockdeck is already running for
this user, which the systemd unit counts as a clean stop. An error is one
line: what went wrong, then what to do.

## Troubleshooting

### The port is taken

With `--addr`, a port in use fails with
`bind: Only one usage of each socket address ... is normally permitted`, and
`serve` says to pick another port with `--addr`, or leave `--addr` out to use a
free one.

### Flockdeck is already running

A second `serve` stops with
`Flockdeck is already running for this user` and names the address it
listens on, without the token. Run `flockdeck` with no command to open it, or
stop it first. To run a second, separate Flockdeck for testing, set `APPDATA` to an empty
folder in that window so it has its own state folder.

### Claude was not found

The first screen, and a project with no sessions, say "Claude Code isn't
installed on *machine*" before you start one. Install Claude Code, then
choose Check again. At each check Flockdeck looks on the PATH it started
with, in `~/.local/bin`, where Claude Code's installer puts it, and where npm
installs it (`%APPDATA%\npm` on Windows, npm's global prefix elsewhere) and
Homebrew on a Mac, so an install in any of them is found without a restart.
The banner says "Sessions run Claude Code. Install it on *machine* from
https://code.claude.com/docs/en/setup, then choose Check again.", naming the
machine, so it reads the same on a phone. If Claude
Code is somewhere else, check `claude --version` in a new window, and start
Flockdeck from a window where that works.

### Signing in

When Claude Code is not signed in, the first screen and New session say
"Claude Code isn't signed in on *machine*" with Sign in, which opens a terminal that runs
`claude auth login`, with the steps beside it. Sign in to Claude in the F1
list does the same. Open the address it prints, sign in, and paste the code
into the terminal. Done checks the sign-in, and keeps the steps open until
Claude Code says it is signed in. On the phone, sign in from the machine, or
run `claude auth login` in a terminal there. Flockdeck never
asks for your Claude password. An `ANTHROPIC_API_KEY` in Flockdeck's
environment overrides a subscription sign-in.

An API key counts as signed in: one in the machine's environment, an
`apiKeyHelper` in Claude's settings, or a key saved in Settings, "Claude and
API keys", for a project, which counts for that project. The first screen,
New session and `flockdeck doctor` then say "an API key is set" instead of
asking you to sign in.

## Build from source

You need Go 1.27 (the version in `go.mod`) and Node 24, as well as what is
listed in [what you need](#what-you-need). The commands below are for
PowerShell; `make build` does the same where you have `make`.

From the repository root:

```powershell
cd ide\web
npm ci
npm run build
cd ..\..
$env:CGO_ENABLED = '0'
go build -o flockdeck.exe ./ide/cmd/flockdeck
```

If you skip `npm run build`, the program has no client inside, and its page
says so.

Check the build:

```powershell
.\flockdeck.exe version
```

A local build prints `dev`. Start it as in [start](#start).
