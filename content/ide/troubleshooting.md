# Troubleshooting

The Flockdeck log is under Settings, "Help and logs". The file is `logs/host.log`
in the state directory: `%APPDATA%\flockdeck-ide` on Windows,
`~/.config/flockdeck-ide` on Linux and
`~/Library/Application Support/flockdeck-ide` on macOS.
[First run](first-run.md#troubleshooting) has more on starting Flockdeck.

## Check this machine

`flockdeck doctor` checks the machine Flockdeck runs on and prints a line for
each check, marked `ok`, `warn` or `fail`. Under each warn and fail is what to
do. It exits 1 when a check fails. It looks at:

- Claude Code: that it is installed, that it is 2.1.269 or later, and that it
  is signed in or has an API key, when Claude Code says.
- git, and its version.
- Flockdeck: whether it is running, and on which port.
- The data folder: that Flockdeck can write to it, that other users cannot open
  it, and the free space on its drive. Less than 5 GB is a
  warn and less than 1 GB a fail. A file Flockdeck could not read and moved
  aside is a warn, named, with "Flockdeck started without it. Open it if you
  need what it held, then delete it."
- Start at sign-in: whether it is on.
- The relay, when remote access is on: how long it takes to answer, and this
  machine's clock against the relay's. A clock more than a minute off is a
  warn, and more than five minutes a fail.
- Updates: the version, whether a later release is out, and whether one is
  downloaded and waiting to be installed.
- Background work: any of Flockdeck's background work, such as the file
  watcher or the update check, that failed five times running and was left
  stopped. Each failure is in the Flockdeck log, and each piece starts again on
  its own until then.
- Each project: whether its folder is there, whether it is a git repository or
  a folder of repositories, whether an API key is saved for it, and the
  language server for each language it holds.

`flockdeck doctor --json` prints the same report as JSON, to send to support.
The relay is the only server it asks over the network, and only when remote
access is on. The report has folder paths and project names, and no token,
credential or account email.

"Check this machine", in Settings > Help and logs, shows the same report for
the machine, marked OK, Warning or Problem. Only an Owner device shows
it.

## Common problems

| Problem | What to do |
| --- | --- |
| "Open the address Flockdeck printed" | The page has no access token. Use the address `flockdeck serve` printed, or run `flockdeck` with no command, which opens the page with its token. |
| `serve` says "Flockdeck is already running for this user" | One Flockdeck runs per user. Run `flockdeck` with no command to open it, or stop it first. |
| `flockdeck remote status` says "Remote access is off, or Flockdeck is not running" while it is on | The command and Flockdeck use different config directories. Set `XDG_CONFIG_HOME` the same for both. |
| Remote shows "Not connected to the relay" | Read the reason shown with it. If the relay wants a join code or an invite, enter it when you turn remote access on. |
| The machine says "Sign in again to reach *name* from your devices" | The relay no longer accepts this machine's sign-in, as after the relay is restored from a backup. Press Sign in again and confirm your email address. Paired devices connect again by themselves, without pairing again. |
| A phone or browser says "*name* isn't available right now" | The machine turned the device away, as while it signs in to the relay again. The device keeps trying, every 30 seconds after the first two minutes, and connects by itself once the machine is back. From two minutes on it also offers Forget *name*, and says "If *name* was signed out of Flockdeck Remote or remote access was turned off, turn it on there. If this device was removed from *name*, forget *name* here and pair again." |
| A phone or browser says "Flockdeck Remote's trial or subscription has ended for this account" | Subscribe in Flockdeck on the machine, under Settings > Remote and account. The device connects again by itself. |
| A banner says "Flockdeck cannot save" | The disk holding Flockdeck's folder is full or read-only, and the banner names it and what was not saved, on the machine and the phone. Free some space, or make the disk writable: Flockdeck saves again once it can, with no restart, and the banner goes. |
| "this copy cannot be replaced" on update | Flockdeck cannot write to its own folder, as with a copy a package manager installed. Update it the way it was installed. |
| The file tree says "... is not there any more" | The project's folder was moved or deleted. Put it back, or close the project from Projects and open it where it is now. |
| A pairing link says "Too many tries. Wait a few minutes, then open the pairing link again." | Flockdeck Remote met a limit. Wait, then open the same link again: it may still work. |
| A pairing link says "Could not reach Flockdeck Remote. Check that this device is online, then open the pairing link again." | Check the phone or browser's connection, then open the same link again. |
| "This link no longer works. Check that Flockdeck is running on your desktop, then make a new link there with Pair a device or flockdeck remote pair." | The link has been used or has expired. Make a new one on the machine. |
| "*name* did not accept this device. To pair it, make a new link on *name* with Pair a device or flockdeck remote pair." | The machine answered no to this device's safety code. Make a new link, and compare the codes again. |
| "The pairing expired before *name* verified this device." | Nobody confirmed the safety code on the machine in time. Make a new link, and confirm the code there while the device shows it. |
| "Could not reach *name* before the pairing expired. Check that Flockdeck is running there, then go back and choose Continue pairing with *name*." | Start Flockdeck on that machine, go back, and choose Continue pairing with *name*. |
| "This is not the machine you paired with" | The link leads to a different machine from the one this device paired with. Nothing was sent. Make a new link on your machine and open that one. |
| Pairing by email says "Too many tries. Wait a few minutes, then try again." | Wait a few minutes before asking for a link or opening one. |
| Pairing by email says "Flockdeck Remote could not do that. Try again in a few minutes." | Try again in a few minutes. |
| Pairing by email says "Pairing by email is not available. Scan the code that Pair a device shows on your desktop instead." | Pair with the QR code from Settings, Devices, Pair a device on the machine. |
| Pairing by email says "This desktop did not pair. Check that Flockdeck is running on it, then ask for a new link." | Start Flockdeck on that machine, then ask for a new link. |
| "Flockdeck was updated since this page opened. Reload the page to open this view." or "... Reload to use the new version." | Press Reload. The page loads the new version. A window shown again after an update offers this once, and never reloads by itself. |
| A phone or browser says "Update Flockdeck on *name* to answer in your own words." or "Update Flockdeck on *name* to read files outside the project." | The device runs a newer Flockdeck than that machine, and the machine's version lacks the feature. Update Flockdeck on the machine. Until then the device hides or turns off what the machine cannot do. |
| "Update failed", or "Not updated:" on the phone | Nothing was changed, and this version keeps running. Press "Check now" and try again later. If it fails again, the Flockdeck log, under Settings, Help and logs, says why. |
| "this folder's .git file points to a network location, so Flockdeck does not run git here" | Flockdeck doesn't run git in a folder whose .git file points to a network location. Work in a checkout whose repository is on this machine. |
| "This machine has *X* GB free. Each Claude Code session uses about *Y* MB." | Starting another session would leave less than 1.5 GB of memory free. End a session you no longer need, or close other programs, and start it again. Start anyway starts it now. "Ask before starting a session when memory is low", in Settings, General, turns the question off. |
| "Claude Code isn't installed" or "Claude Code was not found" | Install Claude Code from https://code.claude.com/docs/en/setup, then choose Check again. At each check Flockdeck looks on its PATH, in `~/.local/bin`, where Claude Code's installer puts it, and where npm and Homebrew install it, with no restart. For an install elsewhere, add its directory to the PATH of whatever starts Flockdeck, then restart Flockdeck, which reads PATH when it starts. |
| "Your session list was damaged and has been reset." (or another list or setting) | Flockdeck could not read that file, so it moved it aside and started without it. The notice says where the old file is kept; Open folder, on the machine, shows it. Open the old file if you need what it held, then delete it, and press Dismiss. `flockdeck doctor` names every file moved aside. |
| "Cannot reach *machine*" with "Check that it is on, awake and online. Still trying." | The machine did not answer. Wake it or bring it online; the page connects by itself once it answers. "Last seen" gives the time, and the day when it was not today. |
| "Cannot reach Flockdeck Remote" with "Check that this device is online. It connects by itself once it is. Still trying." | This device could not reach the relay, so the trouble is its own connection, not the machine. Bring it online; it tries again at once when it is. |
| "That pairing link is incomplete. Copy all of it, or make a new one on your desktop with Pair a device." | The link was cut short when it was copied or sent. Copy the whole link, or press Pair a device on the machine for a new one. |
| "Too many changed files to list: commit or ignore some to see them here" | The working tree has more than 10,000 changes. Commit them, or add generated folders to `.gitignore`, and Changes lists the rest. |
| "Claude Code *X* is too old on *machine*" | Flockdeck needs Claude Code 2.1.269 or later. Choose Update Claude Code, which runs `claude update` in a shell in the dock, then Check again. On the phone, run `claude update` in a terminal on that machine. |
| "The repository is locked" | A git command that stopped part way, by a crash or a closed terminal, left `.git/index.lock` behind, so commits and other git actions fail. When no git is running, Changes and the phone's Review offer Unlock, on an Owner device, which removes the lock. |
| "The disk is full; free some space, then try again." | git could not write. Free some space on the disk that holds the repository, then try again. git's own words are under the message. |
| "git was not allowed to use *path*. Check its permissions, then try again." | The system refused git a file or the `.git` folder. Give the account that runs Flockdeck access to it, then try again. git's own words are under the message. |
| "Couldn't refresh the worktrees, so these are as last read" | git did not answer, as on a loaded machine or with a lock held. Worktrees shows the forecast it last read, and reads again on the next change. A worktree whose status cannot be read says "its state cannot be read". |
| "Flockdeck stopped following this session's screen; restart the session to follow it again." | The part of Flockdeck that follows the session's screen failed, so the session's waiting and finished states no longer change. Restart the session. The failure is in the Flockdeck log. |
| "The file or folder is in use: another program may have it open, such as a virus scanner, the search indexer, an editor or a build. Close it or wait a moment, then try again." | On Windows, another program held the file for longer than the second Flockdeck waits. Close the program that has it open, or wait for the scan or build to finish, then try again. |
| "git was not found" | Install git and make sure it is on the PATH of whatever starts Flockdeck, then restart Flockdeck. |
| "Something went wrong on *machine*. Try again. If it happens again, the Flockdeck log, under Settings, Help and logs, has error *id*" | Try again. If it happens again, open the Flockdeck log in Settings > Help and logs and find the lines with that id: they say what failed. |
| "*path* is not there: it may have been moved or deleted" | The file or folder was moved or deleted after Flockdeck listed it. Refresh the list, or open it from where it is now. |
| "Flockdeck is not allowed to change or read *path*. Check its permissions, then try again" | The account Flockdeck runs as may not read or change it. Give that account access, or choose a file it can reach, then try again. |
| "another program has *path* open. Close it there, then try again" | On Windows, another program holds the file open. Close it in that program, then try again. |
| "*program* is not installed on the machine, or is not on its PATH. Install it, then try again" | Install the program on the machine that runs Flockdeck, or add its folder to the PATH of whatever starts Flockdeck, then try again. |
| "*name* was not found. Install it and make sure it is on PATH, then restart Flockdeck." | A program Flockdeck runs, such as a language server or a debugger, is not on the PATH of whatever starts Flockdeck. Install it or add its folder to that PATH, then restart Flockdeck. |
| "Flockdeck is not allowed to read *path*" or "Flockdeck is not allowed to change *path*" | The file's permissions refuse the user Flockdeck runs as. Check them, then try again. |
| The desktop app says "Flockdeck did not start" | The error under it says why. Put that right; the app keeps trying and shows Flockdeck once it starts. Run `flockdeck doctor` for more. |
| "A name cannot contain < > " \| ? * or a control character" | Windows does not allow these characters in a file or folder name. Rename it without them. |
| "Windows cannot start a program in *folder*: its path is *n* characters long and the most it allows is 258" | Windows starts no program, such as git, a terminal or Claude Code, in a folder whose path is longer than 258 characters, even with long paths turned on. Move the project to a folder with a shorter path. |
| "Flockdeck is not allowed to change that file or folder. Windows controlled folder access is on" | Controlled folder access refuses changes to folders such as Documents. In Windows Security, open Ransomware protection, then Allow an app through Controlled folder access, and add Flockdeck, git and Claude Code. Or keep the project in a folder it does not protect. |
| "*host* could not be found", "*host* could not be reached" or "*host* did not answer in time" | Check the machine's internet connection, then try again. |
| "*host* refused the connection" | Nothing answers at that address. Check that the server is running and the address is right, then try again. |
| A session reads "may be stuck" | It has written nothing, sent no events and used no CPU for 7 minutes. Restart it to resume its conversation, or End it. See [a session that may be stuck](sessions.md#a-session-that-may-be-stuck). |
| A debug session ends with "the debugger stopped unexpectedly" | The debug adapter, such as Delve or js-debug, crashed. Start the debug session again. |
| A local provider says "Not running: Ollama is not installed. Install it from ollama.com. Flockdeck looks for it again at the next Test or session, with no restart.", or a start or move says "Ollama is not installed on this machine. Get it from ollama.com, then start the session again." (or "move the session again") | Install Ollama from ollama.com on the machine that runs Flockdeck. Flockdeck looks for `ollama` on its PATH and, on Windows, where the Ollama installer puts it. For an install elsewhere, add its folder to the PATH of whatever starts Flockdeck, then restart Flockdeck. See [add a local model with Ollama](settings.md#add-a-local-model-with-ollama). |
| A provider says "*name* could not be made ready: *reason*. Then test it again." (or "start the session again") | The reason names the fix where there is one, such as choosing another Port when another program holds it. Put that right in Settings > Providers, then test it or start the session again. |
| A local provider says "the model is not downloaded" | Press Download model on the provider in Settings, Providers, or in More on the phone, and wait for the download to finish. |
| A local provider says "This model doesn't fit in GPU memory at this context length" | Flockdeck loads a model only when all of it fits in GPU memory. Edit the provider and lower Context length, choose a smaller KV cache type, or name a smaller model. |
| A local provider says "not enough free memory to load a model" | Less than 6 GB of the machine's memory is free. Close programs or end sessions you no longer need, then start the session again. |
| A local provider says "port *N* is already in use by another program" or "port *N* is in use by the Ollama provider *name*" | Edit the provider and choose another Port in Settings > Providers. Each provider needs its own. |
| "Ollama is running with this provider's earlier settings; end its sessions to use the new ones" | You changed the provider while sessions run on it. End those sessions, or wait for them to end, then start the new one. |
| A session says "Claude's usage limit is reached" or "Claude's credit has run out" | Continue it on another provider, or wait for the reset. For credit, add it, then press "I've added credit" in the Sessions list. See [when Claude runs out](sessions.md#when-claude-runs-out). |

## Common questions

**What do I need?** git, and Claude Code 2.1.269 or later on your PATH,
signed in. Flockdeck doesn't install Claude Code. See
[what you need](first-run.md#what-you-need).

**Do I need an API key?** No. Claude Code uses the sign-in it already has.
To use a key instead, save one in Settings, "Claude and API keys". See
[signing in](first-run.md#signing-in). Sessions can also run on a local model
or another Anthropic-compatible server, which need no Anthropic sign-in; see
[providers](settings.md#providers).

**Where do a session's changes go?** Into a branch of its own, in a worktree
folder beside the project, unless you chose the project folder when you
started it. Nothing reaches the project's branch until you merge. See
[worktrees](sessions.md#worktrees).

**How do I know a session needs me?** Its state says waiting, the status bar
counts the sessions waiting, and Alt+J (Cmd+Option+] on a Mac) goes to the
next one. Needs you, in Search, lists them with Allow and Deny. See
[follow your sessions](sessions.md#follow-your-sessions).

**Can a session start other sessions?** Yes, when its role can start
helpers, as manager can. Flockdeck asks you first, with Start helper and
Refuse. See [roles and helpers](sessions.md#roles-and-helpers).

**Two branches changed the same file. What now?** The merge card says so
before you merge. Rebase the branch onto the project's branch from its row
in Worktrees, ask the session that made it to resolve them from the card, or
merge and resolve each file in the merge editor. Abort merge
puts the project's branch back. See
[when git stops for conflicts](review.md#when-git-stops-for-conflicts).

**Do sessions keep running when I close the window?** Yes. The desktop app
stays in the tray, and Flockdeck and its sessions keep running. Quitting ends
their current turns, and the next start resumes each conversation. See
[stop](first-run.md#stop).

**Why can't my phone change anything?** A newly paired device joins as
Watch, which can look. Make it an Owner with Make Owner... on its row in
Settings, "Devices". A device paired by email needs its safety code compared
at the machine first. See [pairing and roles](pairing.md).

**Does my code leave my machine?** Flockdeck runs on your machine and
doesn't collect your code. Claude Code talks to Anthropic as it does in a
terminal. A session on a [local provider](settings.md#providers) sends its
requests to the Ollama or mlx-asm server Flockdeck runs on this machine, and one on
another service sends them to that service. Traffic to a paired phone is encrypted end to end, so the relay
can't read it. See [security and encryption](security.md).

**Is Flockdeck free?** The app is, for good: it's free, with its source
available for noncommercial use. Reaching it from your phone through
Flockdeck's shared relay has a free trial, then a subscription; see the
[questions on flockdeck.ai](https://flockdeck.ai/#faq). To subscribe, press
Billing in Settings, "Remote and account". See
[subscribe](first-run.md#subscribe).
