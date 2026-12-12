# Release notes for v1.0.13

This release fixes sessions coming back after a restart, starting at sign-in
and pairing by email in v1.0.12. Update from v1.0.12 as usual.

## Sessions

- [Sessions come back](sessions.md#follow-your-sessions) once Claude Code can
  run again. If Claude Code is missing, being updated or slow to start when
  Flockdeck starts, the sessions wait for the next start, so after you install
  or update it and start Flockdeck again, they all return.
- A session that stops while Flockdeck is starting it, because you quit, sign
  out or update, comes back the next time.
- A helper that had not taken its first prompt yet, such as one still at
  Claude's question about trusting a folder, gets that prompt when it starts
  again. The session that started it hears back as it should.

## Starting at sign-in

- Flockdeck [starts at sign-in](first-run.md#start-at-sign-in) from wherever it
  now is. If you move or rename its folder, the next start updates what runs
  at sign-in.
- On Windows, once the desktop window is installed, signing in starts
  Flockdeck without a console window.
- On Linux, if you turn Flockdeck off in your desktop's startup settings,
  Settings shows "Start Flockdeck when you sign in" as off, and Flockdeck
  leaves it off.
- Only installed releases add themselves to what starts at sign-in. A build
  made from the source code leaves that choice to the release you install.

## Pairing

- Ask for another [email link](pairing.md#pairing-by-email) and every link you
  asked for on that phone or browser still works. Open whichever arrives
  first.
- If the relay can't use the email address you typed, the phone says so and
  asks you to check it.
- `flockdeck remote role <device> owner`, for a device paired by email, asks
  for the answer at the terminal, where you compare its safety code.

## v1.0.12

A project folder can now hold several git repositories, and each works as a
repository of its own. Sessions start again after any stop, and Flockdeck
starts when you sign in, so your sessions are back after a restart of the
computer. Panes move to any side, into the editor or into a floating window.
Pair a phone by scanning a QR code or by an emailed link, and open your first
project from a folder dialog. Everything over the relay is faster, and the
terminal, the editor and Settings gain links, Go to line, pinned tabs and a
search. Update from v1.0.11 as usual.

### Projects with several repositories

- A [project folder can hold several git
  repositories](review.md#projects-with-several-repositories), such as a
  folder of related clones. Flockdeck finds each one up to three folders down.
  A project that is one repository works as before.
- Changes shows every repository in a group of its own, the repository of the
  file open first. Commit makes one commit in each repository with checked
  files, with the same message, and Pull and Push act on each repository with
  something to pull or push. The Repository list picks one repository instead.
- Git features work on the repository of the file open, or the one picked in
  Changes: branches, stashes, the git log, blame, Compare, Review and the
  merge card.
- New worktree and New session ask which repository a worktree is of. The
  Worktrees page and the conflict forecast cover every repository.
- Search and local history follow each repository's ignore rules, language
  servers get each repository as a workspace folder, and Run configurations
  offer each repository's package.json scripts.
- A session in such a folder can start helpers in worktrees. The question
  before a helper starts names the repository.
- The phone's Changes, Review and Start work the same way.

### Sessions come back

- The [sessions](sessions.md) that were running start again the next time
  Flockdeck starts, each in its conversation, however it stopped: Quit
  Flockdeck, Ctrl+C, signing out, shutting down the computer, an update or a
  crash. A session you ended stays ended.
- Flockdeck [starts in the background when you sign in](settings.md#startup),
  with no window. The first start sets this up for your user, with no
  administrator rights. Turn it off in Settings, General, "Start Flockdeck
  when you sign in", or with `flockdeck autostart off`. On Linux with the
  systemd user unit enabled, the unit starts it.
- `flockdeck start` starts the host in the background when none is running.
- Settings, Updates has "Quit Flockdeck" in place of "Stop every session and
  quit". The settings page "Appearance, keys, terminal" is now General.

### Panes move

- [Files, Sessions, Changes, Review, Structure, Team, the terminal, Problems,
  Tests, Debug, Search, Replace in files, Settings, Worktrees and Run
  configurations can each sit at the left, right or bottom, in the editor as a
  tab, or in a floating window](editor.md#arranging-panes).
- Drag a pane by its head, with the place it would land highlighted, or use
  Move to in its Options menu, or the "Move ... to ..." commands in Search.
- Two panes share a side or the bottom, split by a line that resizes them. A
  moved pane keeps its state, such as a terminal's output.
- A pane's stripe button follows it to the side it is on.
- Each device keeps its layout. Reset layout, in a pane's Options, Search and
  Settings, puts the panes back.
- Search as a pane stays open after a result is picked and keeps its query.
  Ctrl+P and Shift twice still open it as a popup.

### Getting started

- [Choose folder...](first-run.md#try-it), beside the folder path, picks a
  project folder instead of typing it. The desktop app opens the system's
  folder dialog. A browser, a remote window and the phone list the computer's
  folders, starting at your home folder.
- [Pair a device](pairing.md) by scanning: Settings shows a new pairing link
  with its QR code and a countdown of its 10 minutes. While remote access is
  on, Settings, Remote and account shows the remote page's address as a QR
  code.
- [Pair by email](pairing.md#pairing-by-email): a phone or browser asks for a
  link sent to the account's address, and pairs as Watch with each desktop
  that allows it. Compare the safety codes to make it an Owner at the
  computer. "Allow pairing by email" is on by default; turn it off in
  Settings, Devices, or with `flockdeck remote email-pairing off`.
- `flockdeck remote join-code` makes a [join
  code](pairing.md#desktops-on-your-account) for another desktop, with its QR
  code, from the command line.
- A [new session](sessions.md#start-a-session) in a new worktree starts with
  its branch named `session-1`, or the next number no branch has, so Start
  session works straight away. The phone's Start does the same.
- The first screen takes `~` for your home folder in a typed path, lists the
  projects closed most recently, and shows Sign in to Claude until Claude Code
  on the computer is signed in.
- Clearer messages when [Claude Code is
  missing](first-run.md#claude-was-not-found), when [a host is already
  running](first-run.md#a-host-is-already-running), and when [the port is
  taken](first-run.md#the-port-is-taken), each with what to do next.

### Terminal, navigation and Settings

- [Ctrl+click](keys.md#menus) (Cmd+click on a Mac) in a terminal opens a web
  address in a new browser tab, and a file path such as `src/app.ts:12:5` in
  the editor at that line and column. A session's terminal looks in the
  session's checkout first. An address or path the terminal wrapped over rows
  opens whole.
- [Go to line](editor.md#go-to-line): Ctrl+G (Cmd+L on a Mac) in the desktop
  app, the line and column in the status bar, or "Go to line" in Search open
  Search ready for a line number.
- [Settings](settings.md) has a search, which narrows its sections to those
  with a matching setting and names the settings that match.
- [F6 and Shift+F6](keys.md) move the focus between the toolbar, the stripes,
  the panes, the editor, floating panes and the status bar, and back to where
  it was in each.
- Esc in a pane outside the editor puts the focus back in the editor.
- The Notifications dialog, from the status bar, lists the last 30 notices
  with their times. One about a session opens that session.
- The session header's "Press Esc" is now Interrupt, and its tooltip says it
  stops Claude's turn.
- Two open files with the same name show their folders in their tabs, and a
  file tab shows its path on hover.
- A window with a mouse keeps the desk layout however narrow it is, such as a
  1280 by 720 screen at 200% zoom.

### Editor

- [Tabs can be pinned](editor.md#tabs-and-splits). A pinned tab comes first in
  its group, has no close button, and stays when the others close. A tab's
  menu also has Close all, Close tabs to the right and Close unmodified tabs.
- Unsplit puts a group's tabs into the group beside it, and Unsplit all makes
  one group of them all.
- Select in Files, Alt+F1 (Cmd+Option+F1 on a Mac), shows the file in Files
  with its folders opened.
- Copy reference copies the file's path and the caret's line, such as
  `src/app.ts:12`, or the lines selected. Copy path is in the editor's and a
  file tab's menus.
- Completion shows the chosen item's documentation beside the list.
- The [TODO view](editor.md#todo) lists the items of the whole project, the
  current file or the changed files.
- [Refactor This](language-servers.md#quick-fixes-signatures-and-inlay-hints),
  Ctrl+Alt+Shift+T (Ctrl+T on a Mac), lists the language server's refactorings
  of the selection or at the caret, such as extract or inline.
- [Surround with](editor.md#surround-with), Alt+Shift+T (Cmd+Option+T), wraps
  the selection or the caret's line in if, for, try, with or a block,
  depending on the language, or in brackets or quotes.
- Ctrl+/ (Cmd+/) comments or uncomments lines, and Ctrl+Shift+/ (Cmd+Option+/)
  puts a block comment round the selection or takes it away.
- Ctrl+Shift+J [joins lines](editor.md#lines-and-selections), and Ctrl+Shift+U
  (Cmd+Shift+U) toggles the case of a word or the selection. Both are in the
  editor's menu too.
- Paste from history, Ctrl+Shift+V (Cmd+Shift+V), lists the last 20 texts
  copied or cut in the editor and pastes the one you pick.
- [Find in files](editor.md#find-in-files) has a key, Ctrl+Shift+F
  (Cmd+Shift+F on a Mac), and searches for the selected text when that is on
  one line. Find in folder..., on a folder in the file tree, searches only
  that folder.
- [Replace in files](editor.md#replace-in-files) has Undo replace, which puts
  each file back as it was just before. A file written since is left alone,
  and the notice says which.
- The file mask of Find and Replace in files reads character classes such as
  `[0-9]` and `[!0-9]`.
- Settings opens with Ctrl+, (Cmd+, on a Mac).

### Running and testing

- The [test runner](editor.md#running-tests) runs pytest. A pytest or `python
  -m pytest` configuration lists its tests by file, class and test, with each
  failure's output, and Rerun and Rerun failed run tests by their node ids.
- Run marks in the gutter: `func main` in a Go program runs or debugs it,
  making a run configuration on the first click if there is none. Each test in
  a node --test, vitest or pytest file runs alone. Ctrl+Shift+F10
  (Ctrl+Shift+R on a Mac) runs the test the caret is in.

### Projects

- The Projects tab lists the ten projects closed most recently, with Reopen,
  and the notice after Close has Undo. Reopening a folder brings back its
  sessions.

### Faster over the relay

- The phone and the remote client send their first reads together. On a link
  with 150 ms round trips, a project's changes show 0.5 s after opening
  instead of 2.2 s.
- A reconnect sends only what changed. With 10,000 changed files it takes 1.6
  KB instead of 680 KB, and with 20 open files of 50 KB, 8 KB instead of 1 MB.
  One more change to a large status takes 238 bytes.
- Review on the phone reads eight diffs at a time: 20 changed files take 0.3 s
  instead of 3.1 s on the same link. Its merge cards read counts only, 367
  bytes instead of 560 KB.
- The remote client starts loading its channel code as the page opens, two
  round trips sooner, and the phone fetches 62 KB before its first screen
  instead of 86 KB.
- After a relay restart, the host tries again every 0.5 to 1.5 s for about a
  minute. Phones and browsers spread their first tries and wait less between
  them: after a 3 second outage a device is back 0.8 s after the relay on
  average, instead of 2.3 s.

### Faster on the computer

- The file tree and Changes draw only the rows in sight, so a folder of 10,000
  files opens in about a tenth of a second instead of nearly two. Typing a
  name still reaches every row.
- Listing a large checkout is eight times faster: 20,000 files take 0.33 s on
  Windows instead of 2.6 s. The command box, search and status gain from it.
- The host answers sooner after it starts: it reads a long local history and
  clears old image uploads once it can answer, and the desktop window finds
  the host it started about 80 ms sooner.
- With Structure open, typing no longer redraws it for each key.
- The host does less for each chunk of a session's output and for its check of
  branches every 2 seconds.

### Phone and Watch devices

- A Watch device no longer sees buttons and menu items it can't use. Where it
  is told what it can't do, it reads "Only an owner device can do this".
- The [phone](phone.md) uses the desk's words: Start session, New session when
  there are none, "No changes in" a branch, and Commit with the number of
  files.
- The phone keeps its layout and the open screen when turned on its side, and
  its Sessions tab counts the sessions waiting for an answer.
- On an iPhone, the field you type in stays above the screen keyboard, and the
  tab bar and terminal tools make room while you type.
- Notices on the phone are as wide as the screen, just above the tab bar, and
  More lists the recent ones.
- On the phone, and on any touch screen, a tap opens a web address or a file
  path in a terminal. On the phone the file opens on Files, at its line. The
  phone terminal's tools have Interrupt.
- Open the full IDE on the phone has a way back: Phone layout, in the status
  bar.
- The phone's status line says "this computer" for a page opened on the host's
  own computer.
- A phone or browser paired with a desktop whose Flockdeck Remote trial or
  subscription has ended [says
  so](pairing.md#when-the-trial-or-subscription-ends), and to subscribe in
  Flockdeck on the desktop under Settings > Remote and account. It connects by
  itself once you have.
- The remote page says what it is for, calls each machine a desktop, and says
  how to pair one from Settings. Settings and `flockdeck remote` call each
  machine on the Remote account a desktop too.
- After the host starts again, a phone page with the old access token asks for
  the new address, as the desk's window does.

### Accessibility

- A screen reader hears a session's state as it changes, and the toolbar's
  project and branch pickers say what they are and that they open a menu.
- The editor's menus are named for what they list, and every menu takes Home
  and End.
- A disabled button stays in the Tab order, and a screen reader reads why it
  is disabled.
- Close and Reopen in Projects leave the focus on the nearest control, and
  each row's buttons name the project.
- The file tree's note on a folder listed only in part is a tree item, and
  says Search finds the other entries. A conflict's buttons say "for conflict
  N", as the page counts them.

### Fixes

- Replace in files no longer sends its replace, or its undo, to another
  project or worktree when the window moves there with the preview open.
- A run mark in a file opened from another worktree runs there, not in the
  window's worktree. A renamed file's run marks follow its new name straight
  away.
- A dialog or Search opened while a pane floats shows above that pane.
- An action in Search that opens Search again, such as Find in files, shows
  its own filter and query.
- A session that ended with no terminal offers Resume once.
- A project whose folder was moved or deleted [says so](troubleshooting.md) in
  the file tree, with what to do.
- The desktop app in a release has no developer tools and no webview
  right-click menu, and ignores a development server's address.
- A test file or pytest id picked to run again is refused when it could read
  as an option.
- Start a team no longer shows "No role can start helpers" for a moment while
  the roles load.
- The Windows uninstaller removes the sign-in start.

The full list is in
[the changes file](https://github.com/Flockdeck/flockdeck/blob/main/ide/docs/changes.md).
