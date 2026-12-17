# Release notes for v1.0.40

When Claude's credit runs out, Wait says to add credit, and once you have,
you can say so and move the sessions back to Anthropic. The first screens say
what to do where a first-time user got stuck, the phone and the desk tell a
screen reader more, and Flockdeck and the desktop app wake less often while
nothing is happening. It is a normal update from v1.0.39.

## Sessions

- When a session runs out of credit, Wait says "Waiting for Claude's credit.
  Once you've added credit, send the session a message to carry on." Before,
  it said "Waiting for Claude's usage to reset" for every limit.
- A limit with no reset time, such as credit that ran out, can be ended from
  the notice that names the sessions on another provider: "I've added
  credit", or "Claude's usage is back" for a usage limit, turns it into the
  offer to move them back, and the limit stays ended after a restart. Before,
  the limit lasted until a turn on Anthropic ended well, so once every
  session had moved off, the offer to move back never came.
- The offer to move sessions back is titled "Claude can be used again",
  whether the usage reset or credit was added.
- The notice of a session out of Claude usage names the provider it can
  continue on: "continue it on *provider* or wait". Before, it said "continue
  it locally" whenever any other provider existed, a remote service included.
- With no provider but Anthropic, Add a provider in a limit's notice opens
  Settings, Providers at the Add field, and on the phone goes to the Add
  field in More. Before, the focus was at the top of the page.

## First run

- When Claude Code is not installed, the banner says "Sessions run Claude
  Code. Install it on *machine* from *setup page*, then choose Check again."
  Before, "Install it from" read, on a phone or through the relay, as
  installing it there.
- With remote access off, Remote says "Turn it on to use Flockdeck from your
  phone, then choose Pair a device", and that Join code and Invite stay empty
  for a new account, with what each code is when they do not.
- A project with nothing committed yet says to commit the files first "in
  Changes" on the desk and "in Review" on the phone, to give sessions
  worktrees of their own.
- Opening a first folder that fails names the path as the machine read it and
  says what to do: "there is no folder at *path*. Check the path, or use
  Choose folder... to pick it", "Flockdeck is not allowed to read *path*.
  Choose a folder your account can read", or "*path* is a file. Give the
  folder it is in". A path that is not a full one gets an example, such as
  ~/code/app.

## Team

- Team's summary line counts each helper once, in this order: waiting, which
  includes out of Claude usage, may be stuck, working, idle, finished and
  stopped. Before, a helper that was idle, out of usage or may be stuck
  counted in the total and in no state, and one that may be stuck was counted
  as working.
- The question before a helper starts names its permission mode as New
  session does, such as "Accept edits (acceptEdits)". Before, it gave Claude
  Code's own value, such as "acceptEdits".
- On the phone, each repository's Branch and merge of a helper in a worktree
  set names the helper for a screen reader, as "Branch and merge web of
  login".

## Review

- Each merge card names its branch, such as "Merge fix into main", and its
  Merge... and Show the diff buttons name it for a screen reader. Before,
  every card on the phone read "Merge into main". A detached checkout reads
  "the checked-out commit" in place of "HEAD".
- With the conflict markers edited away by hand, the bar under the editor
  says "No conflict markers are left." and then what finishes the file, as
  taking a side for the last conflict says "Apply resolves the file."
- "Rebase onto *branch*..." on a merge card says before it starts that if the
  commits conflict, the rebase stops in the worktree: resolve them in its
  Changes, then continue the rebase there.

## Local models

- Test on a provider that cannot start says the reason and the fix, then to
  test it again, as a session start does. Before, an mlx-asm given another
  model or built without its Metal shaders, or an Ollama that is not
  installed, said only "something went wrong".
- A removed provider's local server, or one changed to another kind, runs on
  for the sessions using it and then stops. Removing an Ollama provider also
  ends the download of its model. Before, the server was kept until Flockdeck
  restarted.

## Settings

- Reset layout, from Settings, a pane's Options or Search, says "The panes
  are back where they started" with Undo, which puts the panes back as they
  were and opens again the tabs of panes that were in the editor. Before, it
  could not be undone.
- Settings search finds "log out", "token", "disk space", "subagents", "read
  only", "permissions" and "security": Sign-in, API keys, Space for versions,
  Ask before a session starts a helper, Make Watch, Make Owner and the Audit
  log.
- On a Watch device, each settings page kept on the machine adds "To act from
  this device, make it an Owner: on *machine* or an Owner device, open
  Settings > Devices and choose Make Owner."

## Updates

- "Update failed", in Settings, Updates, now says after the reason "Nothing
  was changed, and this version keeps running. Try again later. If it fails
  again, the Flockdeck log, under Settings, Help and logs, says why."
- "Will restart when idle" says "Flockdeck restarts as soon as no session is
  working. Sessions waiting on you do not hold it up.", naming the version it
  restarts into once one is downloaded. Before, it had only Cancel.
- The download banner names the version as the rest of the page does, not by
  its release tag.
- On the phone, a failed update leaves the Update and restart row saying "Not
  updated: *reason* Nothing was changed. Try again." until the next try.
  Before, the row went back to offering the version with no reason.

## Accessibility

- In a limit's notice, Wait and the way back from it put the focus on the
  first control of what replaces them, and a move, a move back and Not now
  leave it on the nearest control outside the notice. Before, the focus fell
  to the page. A screen reader hears "*session* continues on *provider*"
  after a move, and "*session* is back on Anthropic" after a move back.
- On the phone, when Claude asks for permission with no card to answer, a
  screen reader hears, for example, "Claude is asking to use Bash. Answer
  below."
- Escape in the phone's Find closes it and gives the focus back to the Find
  button.
- The phone's Text size says the size it chose, such as "Text size 16 px."
- A key or prompt the phone's terminal could not send is read out with why.
- Rows in the phone's More no longer start with a session's state, as in
  "idle, All settings". The roster still names each session's state.
- Attach image, on the desk and the phone, says "*file* attached: its path is
  in Claude's prompt".
- Queue prompt opens with the focus in its field, Escape closes it as Cancel
  does, and either way out leaves the focus on the nearest control, such as
  the queued prompt's Clear.
- A provider's Test result in Settings is read out, as on the phone.
- When a lost connection comes back, the desk says "Connected to *machine*
  again." to a screen reader, as the phone does. The phone says it only when
  its band had shown, and no longer reads the whole band out again at each
  retry.
- A desk window whose first connection failed keeps saying so until one
  works, with Try again staying put. Before, it switched between "Cannot
  reach Flockdeck on *machine*" and "Connecting..." at every retry.

## Performance

- Flockdeck keeps one copy of the large answers it sends to windows and
  devices, not one for each connection. With two windows and two watching
  devices each reading the status of 48 checkouts, it held 37.8 MiB for them
  and now holds 17.6 MiB.
- Removing one of three worktrees runs git 8 times instead of 13, and making
  a worktree 13 times instead of 16.
- Since v1.0.39, a merge preview, a merge and a branch summary run git fewer
  times. Each checkout's commit and branch come from one run, and the merge
  preview counts the branch's commits and checks whether it can fast-forward
  in one run, and finds a merge under way without a run of its own.
- The desktop window's first load is 129,183 bytes compressed instead of
  133,089. Its dialogs, the notice, the lines over a session and the queue
  form load when first shown.
- While no session is working, Flockdeck stops looking for stuck sessions,
  which it did twice a minute. Until a window lists a checkout, it no longer
  sweeps for files changed outside it, which it did 4 times a minute.
- The desktop app looks for a quiet moment to restart into an update only
  while one waits, instead of 12 times a minute. While it is linked to
  Flockdeck, it checks on Flockdeck every 30 s instead of every 2 s. A
  Flockdeck that stops answering is still offered a restart within 2 minutes.
- A session's screen is followed without copying the terminal's replay, up to
  512 KiB a session, so 128 busy terminals no longer fill the memory screen
  readers share.

## Fixes

- A window left open for days no longer makes Flockdeck keep more for each
  checkout every time the window shows it.
- Finished helpers of ended sessions are dropped a week after they finish,
  while Flockdeck runs. Before, they were dropped only when Flockdeck
  started, and each team update sent them all.
- The lost-connection dialog says "Your sessions keep running there. If
  Flockdeck restarted, they start again with it." Before, it said "Your
  sessions are still running there.", though a restart, as for an update,
  ends them until Flockdeck starts again.
- On Windows, a read, a new file or a copy that would open a device in place
  of a file is refused: "that name opens a device, not a file; rename it".
- An error from the system names the file or program and says what to do,
  where it said "something went wrong": "*path* is not there: it may have
  been moved or deleted", "Flockdeck is not allowed to change or read *path*.
  Check its permissions, then try again", "another program has *path* open.
  Close it there, then try again", and "*program* is not installed on the
  machine, or is not on its PATH. Install it, then try again".
- A provider that cannot start for any other reason, such as a port another
  program holds or a server that did not answer in time, says "*provider*
  could not be made ready: *reason*. Then test it again." on Test, or
  "...Then start the session again." on a start. Before, Test said "something
  went wrong" and a start gave the reason only in the detail.
- The desktop app does not restart into an update while the page has unsaved
  edits, with its window open or closed, and waits until they are saved.
  Before, a window left out of focus for two minutes restarted and the edits
  were lost.
- While the page has unsaved edits, the tray's Restart to update and Quit ask
  first: "Flockdeck has unsaved edits, and they will be lost. Cancel to go
  back and save them.", with Cancel the default. The page's Quit question
  starts with the files, such as "2 files have unsaved edits, which cannot be
  saved once Flockdeck quits. Cancel to save them first." Before, both went
  ahead and the edits were lost.
- Formatting refused because the language server has not caught up with the
  file now says "Not formatted: the language server has not caught up with
  the file yet. Try again in a moment".
- A repository keeps at most the 200 shelves it lists: shelving one more says
  "this repository has 200 shelves; drop some before shelving more", before
  any change is taken out. Before, shelves past 200 were kept on disk where
  they could be neither seen nor dropped.
- A Flockdeck left running for weeks clears old uploads and discarded refs
  once a day, not only when it starts, and a lead keeps its 20 newest read
  helper answers; unread ones stay.

## Security

- `flockdeck remote desktops` leaves out a desktop whose id is not in the
  relay's own form, as it already did for tunnel ids.

## v1.0.39

Settings search goes to every setting it lists, Remote and account shows one
row for adding another desktop, and the Relay field names the default relay.
Flockdeck can run a local model with mlx-asm on a Mac. It is a normal update
from v1.0.38.

### Settings

- Searching settings goes to and marks every setting it lists, including rows
  whose name runs on, such as "Claude Code on build-01", "Add provider..."
  and "When a helper finishes". Before, they opened their page and nothing
  was marked.
- Remote and account shows "Add another desktop", which "Makes a join code
  that puts another desktop on this account.", once remote access is on, and
  search finds it by join code too. Before, a turned-off "Join code for
  another desktop" row sat above the field "Join code from another desktop
  (optional)", and the two read as one setting.
- At the machine, the Relay field names the default relay, and "Use the
  default relay" puts it in the field, where Change relay... asks as for any
  other. Before, the field said to change it only for a relay you host
  yourself, and once changed there was no way back short of knowing the
  address.
- "Push to this device" says what it does and that it is off by default.
  Without remote access the section says "Push needs remote access, through a
  relay that supports it.", and in a window at the machine it links to Remote
  and account.

### Phone

- Screen reader mode is under More, Settings, with the same hint as Terminal
  settings. Before, a phone reached it only by opening the desktop layout
  from More.

### Local models

- "mlx-asm (local)" is a provider on a Mac: Flockdeck runs an mlx-asm you
  built, serving Qwen4-35B-A3B from a .gguf file on the machine. It takes the
  program, the model file, an optional draft model file with 1 to 7 draft
  tokens, 4-bit weights, the context length, when to stop the server and the
  port, and no address, token or model. Flockdeck downloads neither mlx-asm
  nor a model for it. Test starts it and says what it serves.
- Before mlx-asm starts, Flockdeck checks that the program, the model file
  and mlx-asm's Metal shaders are there and that the model is Qwen4-35B-A3B,
  and says what it found and what is needed. When mlx-asm stops, the status
  gives its last line. Other than on a Mac, the provider is listed with
  "mlx-asm serves models only on a Mac. Use it on a Mac, or add a Local
  (Ollama) provider."

## v1.0.38

The desktop app says when Flockdeck stopped and could not be started again,
and its tray says when Flockdeck is not running. It is a normal update from
v1.0.37.

### Desktop app

- When Flockdeck stops and cannot be started again, the app says "Flockdeck
  stopped and could not be started again" in a system notification, with why
  and when it tries again, even with its window closed. It waits longer after
  each failed start, up to 5 minutes. Before, it tried every 15 seconds and
  said nothing.
- When Flockdeck has not answered for 2 minutes, the tray offers "Restart
  Flockdeck…" and a notification says so once, with how many sessions will
  stop and resume. Restart asks first, with Cancel as the default, and ends
  only the Flockdeck that stopped answering. Nothing ends Flockdeck without
  your asking. Before, a Flockdeck that stopped answering could not be
  replaced.
- While Flockdeck is not running, the tray says so and leaves out Pair a
  device and Start at sign-in, which could not work until it is back.
- A copy of Flockdeck run from the temporary folder, such as a build being
  tried, no longer changes starting at sign-in.
- The app's own log has tokens removed, as Flockdeck's log does.

### Notifications

- A browser window says when a session may be stuck, as the desktop app and
  phone pushes already did: "Fix the form may be stuck: restart it to resume
  its conversation", with a system notification when you are away. Several
  join into one, as "2 sessions may be stuck: Fix the form and Write the
  docs".
- A session out of Claude usage, with no provider but Anthropic, says "add
  another provider to continue it meanwhile, or wait". Before, it said to
  continue it locally, which needs a provider.
- With more than one project open, a notice names the project: "Docs in api
  asked a question". With one open, it reads as before.
- A browser's "may be stuck" notification is taken back once the session
  works again, as one for a waiting session is once it is answered.
- A new setting, "Show session names in notifications", off by default, has
  the browser's and the desktop app's notifications name the session and what
  it needs, such as "Docs asked a question". They never show a prompt or a
  file. Off, they say only that something needs you, as on a locked screen,
  and pushes to phones always do.

### Sessions

- In a project folder that is not a git repository, New session offers Create
  a git repository under its note that sessions share the folder, so each
  session can have a worktree of its own from the start. Before, it was only
  under Changes.
- Claude Code installed with npm, or with Homebrew on a Mac, is found at
  Check again, with no restart. The banner now says "Sessions run Claude
  Code. Install it from https://code.claude.com/docs/en/setup, then choose
  Check again."
- New session says what a team is under Start a team instead: "A team splits
  up a task: its lead session starts helpers, each on a branch of its own,
  with your approval."

### Phone

- While a phone waits to be verified, it keeps showing its safety code, also
  after a reload, and names the Verify button on the machine. Before, the
  code went just as the machine asked for it.
- While the phone makes its keys, it says "Your browser may ask to save a
  passkey for Flockdeck. Save it: this device uses it to confirm it is you
  before it grants access to another device."
- On an iPhone, the advice to add the page to the Home Screen shows while you
  name the device, before Pair. Before, it showed after the keys were made.
- In Safari on an iPhone or iPad, the notifications offer says to pair the
  device again from the Home Screen if Flockdeck lists no desktop there.
- Make Owner straight after Verify says "You compared its safety code when
  you verified it." and does not ask you to compare a code the phone no
  longer shows. Make Owner from the list still compares the codes.

### Accessibility

- After Allow, Deny or a choice in Needs you or on the phone's cards, the
  focus goes to the next request's Allow, or the phone's Next, instead of
  falling to the page.
- While you take sides in a merge conflict, a screen reader hears each take
  once, with the conflict it moved to, such as "Conflict 2 of 3". Taking the
  last one moves the focus to Apply.
- After Start in New session, the focus goes to the new session's terminal,
  instead of falling to the page.
- A line picked in a diff for its hunk's action keeps its + or − sign, with a
  heavier outline and bold text, where it showed a check before.
- An error banner with buttons, such as Claude exited or not saved, reads out
  only its title and words, not its buttons or the output it shows.
- A screen reader hears a permission request's outcome once, such as "Allow:
  Bash make. Waiting for Claude to confirm.", without "Sending..." first.

### Fixes

- When the disk holding Flockdeck's folder is full or read-only, a banner on
  the machine and the phone says "Flockdeck cannot save", naming the disk and
  what was not saved. It says so once, not on every write.
- A list of sessions that could not be saved is saved again as soon as there
  is room, with no restart. Before, it was not tried again until something
  else changed.
- Flockdeck's log no longer runs lines together when the disk fills.
- A clock set forward no longer deletes every upload at once, an image in a
  prompt still queued included. An old upload goes only once a check at least
  12 hours earlier also found it old.
- A clock set back no longer stops git status updating, keeps right-click and
  long-press menus from opening, or delays the check for a connection gone
  quiet.
- Local history no longer gives a version to the wrong writer after the clock
  is set back.

### Security

- A link in a terminal shows on hover the address it opens, whatever its text
  says, and says when it is not a web address and does not open.
- A file, session or branch name with characters that change text direction
  or are otherwise unseen shows them as codes in the file tree,
  confirmations, the rename dialog and notices, so it cannot pass for another
  name.
- A project opened from a folder whose name has such characters is named
  without them.
- Pointing this machine at another relay, client origin or join code is
  refused inside Claude Code and in Flockdeck's terminals, as pairing already
  was. A plain `flockdeck remote enable` still works there.
- Renaming a device checks that you are still an Owner at that moment.
- A revoke, rename or role change the disk could not save is saved again as
  soon as it can be, so a revoked device stays revoked after a restart.
  Before, it was not saved again until another change came along.
- Revoking a device paired by email, while pairing by email is on, says it
  can pair again by email as Watch, and offers Turn off email pairing.

## v1.0.37

A conflict names each side by its branch or commit, an unshelve that
conflicts says where to resolve it, and the phone says when a file has a
conflict. It is a normal update from v1.0.36.

### Conflicts

- The merge editor, the phone's blocks and the take-whole questions name each
  side by its branch, or by the commit being picked or reverted, instead of
  yours and theirs. The panes are titled with those names, and the buttons
  read, for example, "Take main", "Keep both" and "Take readme". Before, a
  merge showed "Yours, HEAD".
- In a rebase the sides are "the new base" and "your commit *id*", with a
  line saying which is which. Before, "Take yours" took the new base, which
  git calls ours.
- Merging unsaved text with the file on disk names the sides "your unsaved
  text" and "the file on disk".
- A shelf or stash put back with conflicts names the sides "your files" and
  "the shelf" or "the stash", with buttons such as Take the shelf. Before,
  they were the branch and git's "theirs".
- After a merge from a branch's card stops on conflicts, the card drops each
  file as it is resolved. With none left it says "No conflicts are left:
  commit the merge to finish it." and has Commit merge. Before, it kept every
  file it stopped on and had no way to finish.
- "Ask *helper* to resolve them" shows on that card once the merge is
  aborted, as the helper's worktree cannot resolve a merge stopped in the
  project folder.
- On the phone, Sessions is headed by a merge or rebase stopped on conflicts,
  such as "Merge in progress on main", with how many files are in conflict,
  and a tap goes to Review.
- An unshelve that leaves conflicts says which files and to resolve them in
  Changes, keeps the shelf to delete once you are done, and offers Resolve,
  which opens the first. When git took none of the shelf, it says nothing was
  changed. Before, one sentence covered both cases, as an error.
- On the phone, a conflicted file in Review says both sides changed it, and
  that Resolve conflict keeps a side for each block; to edit by hand, open it
  on a larger screen. Before, it said "No differences to show."

### Sessions

- A session whose Claude has exited has "Remove from list..." in its menu, on
  its tab and on the phone, which asks 'Remove "*name*" from the list?' and
  says its conversation can be resumed from Earlier. Before, End session was
  turned off and the session stayed in the list.
- On the machine, the Sessions list can act on several sessions at once.
  Ctrl+click (Cmd+click on a Mac), Shift+click or Space and Shift+Up and Down
  pick sessions without opening them, and a bar over the list offers End...,
  Remove from list... and Move to a provider. Each asks once, naming the
  sessions, and says which it leaves out and why, such as "Left out: Gone has
  exited: remove it from the list instead." A picked session that the Show
  filter, a search or a folded group hides is dropped, so the actions apply
  only to sessions in view.
- End finished... takes exited sessions too, as the Finished filter counts
  them, and says how many only leave the list.
- Grouped by state, sessions that may be stuck have their own group, "May be
  stuck", after Waiting. A project's heading counts them, as "1 waiting, 1
  may be stuck, 3". Before, they were listed under Working.
- While any session may be stuck, the Sessions list's Show filter has "May be
  stuck *N*", between Waiting and Working, which shows only those. Before, it
  counted them under Working.
- A session's tab says "may be stuck", marked like a waiting one, or
  "exited", quietly. Before, a tab said only "waiting".
- Once another open project has a team, the Team tool window has a Show
  switch, "This project" and "All projects *N*". All projects lists each team
  under its project's name with its helper counts, and Switch to for a
  project not open. A helper's row opens its session in its own project.
  Before, seeing another project's team meant switching project.
- At the machine's helper limit, Team says so only on sessions that start
  helpers. Before, every running helper's line repeated it.

### Local models

- A local provider's port held by another program is reported as "already in
  use by another program" before Flockdeck starts Ollama there. Before, it
  showed a raw error.
- If Ollama stops during a download, the status says "Ollama stopped before
  the download of *model* finished", with Ollama's last words. Before, it
  showed a connection error and said to check the model name. A download that
  ends without finishing no longer counts as done.
- A session that uses a model of its own on an Ollama provider has that model
  checked and loaded. While Ollama runs another model for the provider's
  other sessions, it refuses the session's model by name, since Ollama loads
  one model at a time and would swap them every turn. A model that is not
  downloaded points to ollama pull.
- A model download says how long it has left, as in "Downloading the model:
  2.0 GB of 19.0 GB, about 17 minutes left", reckoned from its speed once it
  has run ten seconds. Before, it showed only how much had come down.
- While Ollama is not installed, Download model is off, with "Install Ollama
  from ollama.com first", on the desktop layout and the phone. The status
  links to ollama.com and says "Flockdeck looks for it again at the next Test
  or session, with no restart." Before, Download model was offered and failed
  when pressed.
- The Ollama form's KV cache type has a hint: how the context is kept in GPU
  memory. `q8_0` takes half the memory of `f16`, and `q4_0` a quarter, with
  answers a little less good.
- Once Claude's usage limit resets, "Move *N* sessions back" moves only
  sessions between turns, and names the others as offered once their turn
  ends.

### Fixes

- A helper approved after its manager ended, for example from the phone, is
  not started, and the device that approved it is told nothing starts.
- A helper's final answer is saved as the helper stops. If the machine stops
  just then, the answer is stored when the team opens, and the manager gets
  it.
- A helper whose folder was deleted under it is reported to its manager with
  its answer and with why what it changed could not all be read. Before, the
  reason went only to the log.
- Two managers asking for the same new branch at once no longer leave a
  worktree Flockdeck does not recognise: worktrees are made one at a time.
- A session in a turn when Flockdeck restarts, as for an update, comes back
  saying "Flockdeck restarted during this session's turn, so the turn stopped
  part way. Its conversation was resumed: tell it to carry on." Before, it
  came back idle with no word.
- A helper cut off this way, or interrupted, is reported to its manager as
  stopped part way. Before, the manager waited for it until its time ran out.
- A model download under way when Flockdeck restarts goes on after the
  restart, unless the provider's model changed.
- A window that connects again to Flockdeck on a new version says "Flockdeck
  was updated to *version*. Reload this window to use the new version." It
  never reloads by itself.
- A prompt queued from one device is no longer replaced unseen by one queued
  from another. The second is told the queue changed and to look again.
  Before, a prompt already sent could even be sent again.
- Merging a branch another device has just merged says it is already merged.
  Before, it said the branch had new commits.
- Discarding a worktree another device is discarding says the worktree is
  already gone. Before, both could fail part way on git's locks.
- On Linux, what Flockdeck writes to the system journal has tokens and keys
  removed, as its log file already had. Before, a service's output reached
  the journal unchanged.
- One cleaner now removes tokens, keys, credentials in addresses, and join
  codes and invites from the log, the audit log and the `flockdeck doctor`
  report.
- On Windows, Flockdeck's data folder is narrowed to you, SYSTEM and
  Administrators if others could read it, and `flockdeck doctor` checks it.

### Performance

- The worktree list's conflict forecast keeps each worktree's snapshot
  between refreshes, and makes a new one only for a worktree that changed. In
  a repository of 100,000 files with 5 worktrees, a refresh with nothing
  changed runs 24 git commands instead of 82.
- The first load stays the size it was in v1.0.36 despite this release's
  additions. Compressed, the phone's is 47,685 bytes (48,196 in v1.0.36), the
  desktop layout's 131,946 (131,944), and the part they share 32,648
  (32,696). Notices, What's new, provider names and other parts load when
  they are first needed.

## v1.0.36

A view that cannot read what it shows says why and offers Try again, and
empty lists say what is missing and how to get back. The keyboard keeps its
place when you close a tab, dismiss a notice or delete a row. It is a normal
update from v1.0.35.

### Views

- A view whose first read fails, such as the git log, branches, stashes,
  push, shelves, the compare tabs, history, Structure, roles, devices or
  bisect, shows why with Try again. Try again is left out where reading again
  would get the same answer, as for a push with no remote, and the message
  says what to change.
- A read with no answer after 10 seconds says "Still waiting for the
  machine." and offers Try again, which starts a fresh read. The first read
  is not cut off. Before, the loading text showed for ever.
- In Team, what a helper returned that could not be read says so, with Try
  again, on the desktop and the phone. Before, it looked as if the helper had
  returned nothing.
- On the phone, a devices list on More or a file's changes in Review that
  could not be read says so with Try again. Before, the devices list showed a
  bare banner, and a file's changes turned into a toast and a file with no
  hunks.
- The phone's Queue has a line beside it: "Queue sends what you typed once
  Claude waits at its prompt, not while it works." Before, it had only a
  tooltip, which a touch screen does not show.
- Pairing a device says the safety code is how you know the device is yours:
  when it matches the one shown here, the device is yours.
- New session's folded Options reads "your settings" when nothing is changed,
  on the desktop and the phone. Before, it read "defaults".
- The git views in a folder without git say "This folder is not a git
  repository" and offer Create a git repository, as Changes does.
- Branches with nothing filtered say "No remote branches." and "No tags."
  instead of "No remote branch matches." and "No tag matches.". A filter that
  leaves nothing offers Clear filter, and a session list filtered to nothing
  offers Show all sessions.
- Test history that could not be read says "The earlier runs could not be
  read." with Try again. Before, it said to press History again.
- Runs with no configurations says "No run configurations yet. A run
  configuration is a command to run in the project, such as a build or a
  server. Add one with New run configuration."
- Every button that tried a connection or a read again says Try again.
  Before, connections said Retry.

### Undo

- Deleting a file offers Undo, which writes back the version local history
  kept. A deleted folder's notice opens its local history. The question no
  longer says git can restore a file only if it was committed: it says "Local
  history keeps it if it is text under 1 MB, and Undo brings it back."
- Deleting a merged branch no longer asks first, and the notice offers Undo,
  which makes the branch again at the commit it was at. A branch git finds
  not merged is still asked about, and the question says Undo puts it back.
  Before, the notice gave a git command with nothing to press.
- A reset offers Undo, which moves the branch back to where it was, in the
  same mode, while the branch is still where the reset left it. For a hard
  reset that drops uncommitted changes, the question says those come back
  only from local history.
- Dropping a stash and deleting a local tag happen at once, and the notice
  offers Undo. A stash comes back at the top of the list, and a tag with its
  message and tagger. "Delete here and on the remote..." is its own item on a
  tag, and still asks, as nothing puts the remote's tag back. A machine
  running a version before v1.0.36 asks first, and says this cannot be
  undone.
- Deleting a shelf says its changes are lost and it cannot be undone.
  Revoking a device says it can come back only by pairing again.

### Team

- A finished helper's tab says "Finished. Its answer went back to
  *manager*.", and a helper with a worktree of its own offers Review its
  branch there. Before, the tab read idle, with Queue prompt and Interrupt.
- The Team tool's summary line, such as "1 helper: 1 finished", has Show in
  Team, which opens the Team tab with the helpers' answers and Review branch.
- Asked to start a helper with no worktree of its own, the question says it
  works on the same files as its manager, by the manager's name. Before, it
  said "shares this folder".
- Review with no checks says each check is a name and a command in
  .flockdeck/checks.json, and Create checks.json makes the file in the
  project folder with one check to fill in and opens it. Under a helper's
  review it says "A branch has its checks once it has the committed file.",
  as each branch reads its checks from its own copy. Until its command is
  filled in, Checks says what each check needs.
- Team with no helpers says a manager is a session whose role can start
  helpers.

### Accessibility

- Closing a tab with Delete leaves the focus on the tab shown next. Before,
  it went to the page, where Tab starts again from the top.
- Dismissing a notice or a toast moves the focus to the nearest control left,
  and deleting a bookmark, breakpoint or watch row with Delete moves it to
  the nearest row left.
- Keyboard shortcuts now lists Shift+F10 and the Menu key for the focused
  item's menu, the arrows along a tab strip, and Delete for closing a tab and
  removing a bookmark.
- A screen reader reads a session's state once. Before, the tab's header read
  it twice, as in "idle idle".

### Fixes

- Taking a hunk, saving an attachment, a git status poll, and reading a
  version kept in local history no longer read a whole file into memory,
  whatever its size. A hunk's file is hashed as it is read. An uploads folder
  .gitignore of another size than Flockdeck's is refused without being read.
  A repository's configuration file over 1 MB is not kept between polls, and
  git is asked each time. A kept version larger than local history ever
  writes is refused.
- On Windows, an update stopped between moving the running program aside and
  putting the new one in could leave nothing under the program's name, and
  when it was the desktop app, the next start removed both copies. The next
  start now puts the new program in place, or the old one back, before it
  cleans up.
- A commit of staged changes stopped partway could leave a committed file
  looking staged back to its old content, so the next commit would undo it.
  The file is now staged before git commits, so what is staged agrees with
  the commit at any point, and a commit that fails takes it back out.
- A worktree that Flockdeck stopped while creating, alone or as one of a set,
  is still Flockdeck's, and Discard work removes it as usual. Before,
  Flockdeck took it for one made by hand and would not discard it. The
  worktree is now recorded before git makes it, and the record is kept or
  dropped at the next start.
- The git log and the stash list of a project's main folder read again after
  a commit, a stash or a drop there. Before, they stayed as they were.
- A clock set forward and back again no longer makes Flockdeck delete
  discarded work or local history at once. Something past its age goes only
  once a check at least 12 hours earlier found it past its age too.
- Waking the machine from sleep no longer marks sessions as stuck or notifies
  the phone: the time it slept does not count as a session's quiet time.
- A usage limit that reset while the machine slept ends on waking. Before, it
  could stay shown for hours.
- A device waiting to be verified, added at a time the clock has not yet
  reached, lapses, so a clock put back does not keep it waiting.
- On macOS, a file whose accented name is stored decomposed is listed by the
  name git gives it, in the file tree, find, search and watching. Its change
  mark shows in the tree, and it no longer opens in two tabs.
- On Windows, a file named CON, NUL, COM1 or another name Windows keeps for a
  device is refused with "Windows keeps the name *name* for a device".
  Before, it said the file was not inside the project.
- A connected device can no longer make the machine set aside up to 1 MB of
  memory for each message by announcing a large message and not sending it.
  The memory for a message now grows with what arrives.

### Performance

- The desktop window's first load is 134.1 KB compressed instead of 141.5 KB.
  The language status, the session's branch tab and the review tab's title no
  longer bring in the results views and the review's model before they are
  needed.
- In a repository of 100,000 files on Windows, the file tree's first level
  opens in 18 ms instead of 4.7 s.
- With 5,000 branches, the branch list takes 0.25 to 0.36 s instead of 2.1 to
  2.4 s, as Flockdeck asks git for upstreams only of the branches that have
  one.
- Find in files in a repository of 100,000 files takes 2.2 s instead of 32.6
  s, as it reads unchanged files from git's index.
- The list of worktrees with several large changed checkouts finishes its
  conflict forecast. Before, it could give up at git's time limit.

## v1.0.35

Scrolling down a long branch diff draws the files below again. Find in files
groups its results by file and says where it searches, and a search pattern
with a mistake says what is wrong in words. The phone redraws far less while
sessions work, and a fault in one piece of background work no longer ends
Flockdeck. It is a normal update from v1.0.34.

### Search

- Find in files and Replace in files say where they search, such as "In
  orchard, all 3 repositories. Files git ignores, binary files and links are
  not searched." In a worktree they name it and the session working there,
  and say it is not the project folder.
- Find in files lists each file once, with its path and match count, and its
  matches under it by line. The arrow keys move from one match to the next,
  across files, and a screen reader hears each match with its file and line.
- The phone's text search in Files says where it searches, groups its results
  by file the same way, and says "More than 500 results. Narrow the search."
  when the machine stops at 500. Before, it said nothing.
- A search pattern that is not valid says what is wrong with it as you typed
  it, such as "the pattern is not valid: a ( has no ) to close it" or "* has
  nothing before it to repeat; write \* to find the character itself".
  Lookahead, lookbehind and backreferences are said to be unsupported.
  Before, the message quoted Go's parser on a pattern you never typed, such
  as "missing closing ): `(?i)(?:f()`".

### Git

- Checking out a branch with uncommitted changes asks first: "Check out
  *branch* with your uncommitted changes?", with Bring them, Stash and check
  out, or Cancel, and says after which it did. Before, the changes were
  carried across without a word.
- A branch checked out in a session's worktree is refused by name. Checking
  it out says "*branch* is checked out in the worktree *name*, and a branch
  can be checked out in one place only. Open that worktree, or make a new
  branch from *branch*". Deleting it says to remove that worktree, or check
  out another branch there, first. Before, git's own "already used by
  worktree" line showed.
- Discard work on a worktree first keeps its uncommitted files, every file
  not committed and not ignored, as a commit that moves no branch. The audit
  log names it as "discard uncommitted work", with where it is kept, and it
  is kept for 30 days, so the files can be got back. The confirmation says
  "The audit log names a commit that holds it for 30 days." If they cannot be
  kept, nothing is discarded: "nothing was discarded: what it holds could not
  be kept first". Before, the uncommitted files were lost.
- With two commits picked in the git log, their menu has "Compare these two".
  It lists the files that differ from the older commit to the newer, and each
  file opens with the older on the left and the newer on the right. On the
  phone, commits are picked with "Add to selection" in a row's menu, now on a
  Watch device too, which can compare but not cherry-pick or revert. A
  machine running a version before v1.0.35 does not offer it.
- Shelving reverts only the files that did not change while it shelved, and
  names any it left: "*file* changed while shelving, so it was left as it
  is." Before, a write in between was reverted without being on the shelf.
  Shelving reads each file a piece at a time, so a very large file no longer
  takes its size in memory. A machine running a version before v1.0.35 does
  not name them.
- A merge commit's line in the git log and in Compare branches starts "Merge
  of 2 branches".
- Restoring a version from local history has Undo, which puts the file back
  as it was before the restore. If the file was written since, as by a
  session, Undo is refused and says so.

### Terminal

- A large paste into a terminal goes in pieces, one at a time, waiting while
  the program reads slowly, so it is no longer lost and arrives whole.
  Before, a paste over 1 MB failed whole. A paste over 100,000 characters
  asks first, "Paste this much?", saying how large it is and that it goes in
  as typed, all of it.
- Find in a terminal past 1,000 matches says "More than 1,000 matches. Narrow
  the search." instead of "0 of 1000". With no match it says how far back it
  looked, such as "No matches in the last 10,000 lines". On the computer and
  the phone.

### Review

- Scrolling down a long branch diff draws the files below. Before, files that
  were waiting when the diff opened could stay blank.
- Changes not yet committed are drawn as you scroll to them, as the branch's
  are. In the test, 300 uncommitted files drew 330 lines at open instead of
  4,092.
- A file of more than 1,000 lines is folded, saying "A large file: 4,000
  lines.", with Show its lines. The change keys, a comment's link and Show
  draw it.

### Accessibility

- In a window under 900 pixels wide, such as 1280 wide at 200% zoom, the
  toolbar cuts names to 14 characters and the search field gives way, so New
  session stays on screen.
- In a contrast theme, lines picked for a comment take the system's
  highlight, the compare's changed lines take a bar and changed words an
  underline, and a chosen control's focus ring takes the page's text colour.
  Before, each was shown by a fill the theme takes away.

### Fixes

- On a slow connection, a second click or key before a button showed it was
  busy could run its action again: two sessions started, a confirmed merge
  run twice, or a phone prompt typed twice. It now runs once.
- A busy button counts the seconds once its action passes 5 s, such as
  "Merging... 7 s", so a slow action can be told from a stuck one.
- Team says "Loading the team..." until the sessions are read. Before, on a
  slow connection it said "No helpers yet" and then drew the team.
- On Windows, when another program holds a file open for a moment, Flockdeck
  waits up to a second and tries again before moving or deleting it in the
  file tree, discarding a new file, dropping a shelf, removing a worktree's
  folder, or staging with git. If it is still held, the message names the
  likely cause: "The file or folder is in use: another program may have it
  open, such as a virus scanner, the search indexer, an editor or a build.
  Close it or wait a moment, then try again." Before, these failed at once,
  and removing a worktree could leave its folder behind.
- A fault in one piece of Flockdeck's background work no longer ends
  Flockdeck and every session with it. It is written to the Flockdeck log,
  and the work starts again after a second, then twice as long each time up
  to a minute: the file watcher, the history sweep, the branch and worktree
  watcher, the stuck-session watch, the daily update check, the relay watch
  and the language servers. After five tries it stays stopped, and Check this
  machine names it under the new Background work check.
- Ending a session with a prompt queued for it says "The prompt queued for
  *session* is not sent."
- A session whose screen Flockdeck can no longer follow says "Flockdeck
  stopped following this session's screen; restart the session to follow it
  again."
- A branch name check that git did not answer no longer reads as "not a
  branch name".
- When several sessions ended in quick succession, an ended session could
  stay in the computer's session list until the next refresh, because an
  older read of the list could arrive last. An older answer is now left.
- An open file read again after a change on disk or a reconnect no longer
  puts older text into the editor when an older read arrives last.
- An older git status read arriving last no longer replaces a newer one,
  which could close the diffs of changes it did not list.
- Usage no longer goes back to an older figure after a reload.
- The phone's Start no longer suggests a branch name, or checks whether it
  exists, against the repository picked before.
- A JavaScript debug session whose program ends while the debugger is still
  starting, as on a busy computer, now ends with its exit code. Before, it
  ended with "the debugger has ended" and no exit code.

### Performance

- The phone redraws only what changes while sessions work. With 10 sessions
  working, a session's screen drew 900 times instead of 9,000 in the test,
  the session list 2,200 instead of 8,800, and Team 800 instead of 6,000.
- A key typed in a terminal no longer makes the browser lay the page out
  again before the key is sent. In the test, 50 keys measured the terminal 3
  times instead of 52.
- With no window open, as when Flockdeck starts at sign-in, the machine
  running it wakes 6 times a minute instead of 119. Watching files, branches
  and the relay waits until a window is open, and the language servers' clock
  waits while none runs.

## v1.0.34

A local model's download can be cancelled, and is checked against the disk
and the GPU before it comes down. Ollama is started again when it stops
mid-turn. A Settings page can be put back to its defaults in one, and
Settings search finds a setting by what it does. When git does not answer,
the conflict forecast and the merge preview say so instead of "no conflicts".
It is a normal update from v1.0.33.

### Local models

- A model's download has Cancel download on the provider's page in Settings
  and on the phone. Flockdeck then says "The download of *model* was
  cancelled. What came down is kept, so downloading it again goes on from
  there." A host before this release has no Cancel.
- At the first size Ollama gives, a download the disk has no room for stops
  before the rest comes down: "*model* needs about 11.8 GB more, and the disk
  that holds *folder* has 5.0 GB free. Free some space on that disk, then
  download it again."
- A disk that fills during a download says "The disk that holds *folder* is
  full, so the download of *model* stopped. Free some space, then download it
  again: what came down is kept." Before, it gave Ollama's words and advice
  to check the model name.
- A model larger than the computer's GPU memory stops at the start of its
  download: "*model* is about 18.0 GB, more than this computer's 8.0 GB of
  GPU memory, so it would download and then not load. Choose a smaller model
  for this provider in Settings > Providers." Before, it downloaded and was
  refused at its first session.
- When Ollama stops by itself mid-turn, it is started again for the sessions
  still using it, once a minute at most. If it stops again within the minute,
  Flockdeck says "Ollama stopped by itself, again within a minute of
  starting. Its sessions cannot go on until it runs: check Ollama, then
  restart them."
- In Team on the computer, a helper moved to a local model has the provider's
  badge, as it has in the session list and the phone's Team.

### Flockdeck Remote

- Something only the machine's own window may do, refused in a remote window,
  now says "Only a window on *machine* itself can do this". Before, "This can
  only be done on this computer" read as the device in hand.
- A save made as the connection drops says "Not saved yet: the connection is
  lost. It is saved once it is back." and is saved when the connection
  returns. If the file changed on disk meanwhile, Flockdeck still asks.
  Before, the save failed with "Not connected" and nothing was saved until
  you saved again.
- A remote window's browser tab is titled "*machine* · Flockdeck", still led
  by how many sessions wait.
- The Remote chip says on hover "Leave *machine* and choose another machine",
  which is what clicking it does.

### Settings

- General, Editor and Terminal each have "Restore this page's defaults", with
  Undo. It restores the settings the page shows from the computer and says
  "Defaults restored, on every device that reaches *machine*." Each device's
  own settings, the layout and screen reader mode, stay as they are.
- Settings search finds a setting by what it does as well as by its label:
  "blink" finds the terminal's Cursor, "parameter names" finds Inlay hints,
  "lost phone" finds Revoke, and "release notes" finds What's new.
- A provider's edit form says "Sessions started after you save use these
  settings; running ones keep theirs until they restart." For a local
  provider it adds "Flockdeck's Ollama server starts again with its new
  settings once none of its sessions are running."

### Fixes

- When git does not answer, as on a loaded computer or with a lock held, the
  conflict forecast, the merge order and the merge preview no longer read it
  as no conflicts. The window keeps the forecast it last read and Worktrees
  says "Couldn't refresh the worktrees, so these are as last read". A
  worktree whose status cannot be read says "its state cannot be read"
  instead of showing as clean.
- A helper whose folder's commit git did not give is not started, and
  Flockdeck says git did not say what the folder has checked out, so its
  changes could not be told apart, and to try again. Before, it started and
  later reported having changed nothing.
- A branch with no upstream whose commits git did not count no longer reads
  as nothing to push.
- A shelve stops before anything is taken out when the repository's first
  commits cannot be read.
- A file's local history no longer takes its committed versions for none when
  git did not give them.

### Performance

- With 10 sessions at work, the Sessions list redraws only the row of a
  session that changes: in the test, 4,524 renders became 1,124.
- Team no longer redraws on usage and file events that do not change it: 820
  components drawn became 20.

## v1.0.33

Team says when a lead is at its helper limit and lets you end its finished
helpers there, and a lead's tab names a helper waiting for you. Review
comments are numbered, the session is asked which it changed, and the
comments bar follows what the session does with them. It is a normal update
from v1.0.31, and brings the v1.0.32 changes too, as v1.0.32 had no release
of its own.

### Helpers

- A lead at its helper limit says so in Team: "4 of 4 helpers running, the
  most at once: end *names*, finished, to start another". A helper that has
  answered keeps running, and its place, until it is ended. "End 2 finished
  helpers" ends them in one, saying "Each process stops, which frees its
  place for another helper. Its branch and its answer stay."
- Each running helper has End in Team on the computer, as on the phone, and
  each helper's line says what it has cost.
- A lead asking for a helper past the limit is told the names of its finished
  helpers and to ask you to end them in Team, or, when none has finished, to
  wait for one.
- When the computer's limit is the one reached, Team says "8 of 8 helpers on
  this computer, the most at once: another starts when one is ended". The
  window now takes both limits from the host.
- A lead's tab says how many helpers run, names each one waiting or out of
  usage "which only you can answer", with Open to go to it, and has Show in
  Team. The lead's screen on the phone has the same line, with Open and Team.
- A push of a finished turn held while you were at the computer goes only if
  that session is still at rest. Before, it went if any session was.

### Review

- Review comments sent to a session are numbered, and the session is asked to
  say by number which it changed, and why not for the rest.
- After Send, the comments bar says what the session is doing with them:
  "*session* gets them once it is at its prompt", "is working on them", "is
  waiting for you", or "has finished: read its reply, then resolve each one
  it dealt with".
- Open comments on lines changed since they were written are counted apart,
  such as "3 open comments are on lines changed since they were written",
  with Resolve all 3. Comments on lines as they were are left to you.
- Next changed, beside the count of files viewed, goes to the next file the
  session changed since you marked it viewed, at its Viewed box, on the
  computer and in the phone's branch diff.

### Fixes

- After one slow look for file changes, such as 4.8 s on Windows with eight
  sessions starting, changes on disk are reported within 10 s instead of 48
  s.

### Security

- Scratch folders a stopped host left in the temporary folder, holding copies
  of a repository's index and file contents, are removed when the host
  starts, once nothing in them has changed for an hour.

## v1.0.32

Git's actions are in Search, a project folder that is not a git repository
can become one from Changes, and a repository a stopped git left locked can
be unlocked. Long conversations page and search faster. It is a normal update
from v1.0.31.

### Search

- Search has git's actions: Commit, Push, Pull, Fetch, stashing, Undo last
  commit, Branches, the log and Review, on the checkout git works on. Other
  words find them too: save for Commit, update or sync for Pull and Fetch,
  history for the log, and switch for Branches. Commit opens Changes at the
  message, and its row shows Ctrl+Enter (Cmd+Enter on a Mac), the key that
  commits there.
- An action that cannot run now is listed dimmed, with why in place of its
  detail, such as "Only an Owner device can do this" or "No changes to
  commit". Choosing it says why and leaves Search open. Before, it was left
  out.
- The last 20 actions you chose come first, newest first, among those a query
  matches, and lead the list when there is no query.
- Keyboard shortcuts lists every key the window answers, adding Find in
  terminal (Ctrl+Shift+F, or Cmd+F on a Mac), Ctrl+Enter to save a review
  comment, Shift+Space to pick a range of a diff's lines, Delete to remove a
  breakpoint or watch, and F2 to set a variable.

### Git repositories

- In a project folder that is not a git repository, Changes and the phone's
  Review say "This folder is not a git repository" and offer Create a git
  repository: "Make it one to commit from here, give each session a branch
  and worktree of its own, and review a session's work before it is merged.
  Nothing is committed: its files become changes for your first commit." A
  host before this release has the button disabled, with Update Flockdeck to
  make this folder a git repository.
- Worktrees in such a folder says the same, with Create a git repository,
  instead of git's "fatal: not a git repository".
- Until something is committed, a new session on the computer or the phone
  works in the project folder and says why: "Nothing is committed yet, so the
  session works in the project folder: a new worktree starts from a commit
  and would have none of the files. Commit them first to give sessions
  worktrees of their own." Before, it got a worktree with none of the files.
- When a git command that stopped part way, by a crash or a closed terminal,
  left the repository locked, Changes and the phone's Review say "The
  repository is locked": "A git command that stopped part way left this
  repository locked, so commits and other git actions fail. No git is running
  now, so the lock can be removed safely." Unlock removes the lock. It is
  offered only to an Owner device, and only while no git runs on the
  computer.
- A git action on a full disk says "The disk is full; free some space, then
  try again.", with git's own words as the detail.
- A git action refused by the system's permissions says "git was not allowed
  to use *path*. Check its permissions, then try again.", naming the file git
  quoted, with git's own words as the detail. When git names no file, it says
  "git was not allowed to use a file of the repository. Check the permissions
  of its files and .git folder, then try again."
- A change to a checkout's git configuration is seen by the next git action,
  not up to 2 s later.

### Sessions

- New session's first message and Ask for changes' text are kept on the
  device for each project and checkout, so a restart or a reloaded window no
  longer loses them. They go once sent.
- When a session on screen starts waiting, finishes or runs out of usage, a
  screen reader is told, with no notice drawn. Sessions that do so together
  are told in one line.
- A helper's turn end is told, and pushed to a phone, only if the helper is
  still finished 20 seconds later, and a notice that told it is taken back if
  the helper goes back to work. Waits and sessions out of usage are told at
  once, as before. With five helpers at work for an hour, 40 notices became
  15, and 40 phone pushes became 15: the 10 waits and the 5 helpers done.
- On a busy computer, a finished helper could be reported as having changed
  no files, and a folder's own changes could be taken for none when a helper
  started in it, because all the git runs that read the changes shared one 3
  s limit. Each git run now has its own limit.

### Performance

- Each page after the first of a long conversation loads in 30 ms instead of
  256 to 340 ms.
- Searching conversations parses only the lines that may hold the query: a
  185 MB transcript is read in 420 to 440 ms instead of 670 to 770 ms,
  allocating 4 to 6 MB instead of 53 MB.
- Windows that ask for the worktree list at the same time share one read.
- A repeat forecast of 11 worktrees runs git's merge-tree 5 times instead of
  50.

## v1.0.31

Commit takes only the staged parts of a partly staged file, and the phone can
stage hunks and undo the last commit. The commit message you are writing is
kept for each checkout, and the commit box says when a session is writing in
the same checkout. A phone takes no output from terminals it is not showing
and reads git's status only in Review. It is a normal update from v1.0.30.

### Commits

- When a checked file is partly staged, Commit commits only its staged parts.
  The button reads "Commit staged parts" (or "Amend with staged parts"), with
  "Commit whole files" beside it. Before, a hunk or lines staged in the diff
  went into the commit with the rest of the file, with nothing said. The
  unstaged changes stay in the working tree, and anything else staged stays
  staged and out of the commit. A commit git refuses, as by a failing
  pre-commit hook, leaves what is staged as it was.
- Against a host before this release, Commit takes the file whole, and a note
  says so: "*file* is partly staged, and Commit takes it whole. To commit
  only the staged parts, update Flockdeck on *machine*."
- The commit message being written is kept on the device for each project,
  checkout and repository, so it is back after going to another worktree and
  back, or after the phone reloads the page. A committed or cleared message
  is dropped. An amend's message is not kept.
- A first line longer than 72 characters is pointed out under the commit box,
  with "The first line is *n* characters. Git log and most tools show about
  72; the rest can go below a blank line."
- When a session is working in the checkout being committed, the commit box
  names it: "*session* is working in this checkout. A file being written now
  would be committed half done: check the diff, or commit once it stops."
  Commit still works. Sessions in other worktrees are left out.
- A session that wrote a file you have checked in the last five minutes is
  named too, even once it has stopped: "api wrote src/a.ts 40 s ago. Check
  the diff to see that it is finished." A working session also says which
  checked file it wrote. A host before this release names only a working
  session.
- These hints show on the computer and the phone.

### Merges

- A merge blocked by the project folder, by its uncommitted changes, a merge
  under way there or an untracked file the merge would replace, offers "Show
  changes in *branch*". It opens the project folder's Changes, where you can
  commit, stash, or finish or abort the merge.
- When Rebase onto *branch*... stops on conflicts, the worktree's Changes
  opens with its first conflict, and Flockdeck says "The rebase of *worktree*
  stopped on *n* conflicts. Resolve them in its Changes, then continue the
  rebase there."

### Phone

- Under an open file's diff in Review, "Stage hunks" lists its changes not
  staged, each hunk with Stage, and those staged, each with Unstage. A partly
  staged file then commits as on the computer.
- Review has Undo last commit..., with the same confirmation as on the
  computer, saying whether the commit is already pushed. The branch goes back
  one commit with its changes staged and its message back in the box.
- Over Flockdeck Remote, a terminal the phone is not showing stops taking
  output. When it is shown again, the latest output comes after "[Skipped
  ahead to the latest output]". A phone that has looked at busy sessions and
  gone back to the list no longer streams all their output: in the test, 768
  KB instead of 3 MB.
- A phone that changes network or wakes from sleep checks its connection
  once, not three times.

### Performance

- The phone reads git's status only in Review. With three sessions writing a
  file every 2 s, a phone on its session list made 30 status reads a minute
  and now makes none.
- On the computer, while changes keep coming, git's status is read at most
  every 2 s, and the last change is always read. With three agents each
  writing a file every 2 s, the host ran git 99 times a minute instead of
  270. Saving, focusing the window and opening a review read it at once.
- The window's entry script is 33.2 KB instead of 35.1 KB, and the phone's
  first load 49.5 KB instead of 50.7 KB.

## v1.0.30

The phone says more plainly why it cannot reach a desktop and what to do:
whether the trouble is this device's own connection, a desktop that has
turned it away for a while, or a pairing link cut short. Settings say their
defaults and confirm what saving did, the terminal has a key for Find, and
windows load less and hold less in memory. It is a normal update from
v1.0.29.

### Phone

- When the phone cannot reach Flockdeck Remote itself, because it is offline
  or the relay is down, it says "Cannot reach Flockdeck Remote" and "Check
  that this device is online. It connects by itself once it is. Still
  trying." It tries again at once when the device is back online. Before, it
  said the desktop could not be reached. Pairing says the same: "Could not
  reach Flockdeck Remote. Check that this device is online."
- After two minutes of a desktop turning the phone away, it adds "If
  *desktop* was signed out of Flockdeck Remote or remote access was turned
  off, turn it on there. If this device was removed from *desktop*, forget
  *desktop* here and pair again." The open window says the same.
- "Last seen" gives the day as well as the time when the desktop was last
  seen on another day.
- A pairing link that is cut short says "That pairing link is incomplete.
  Copy all of it, or make a new one on your desktop with Pair a device."

### Settings

- Every switch in Settings says "On by default." or "Off by default." after
  its hint, and the default accent colour is marked "(default)".
- Saving the TODO words says "Saved. The TODO view lists these words.", and
  saving the js-debug path "Saved. The next debug session uses it."
- Use the PATH puts the js-debug path back to its default, js-debug-adapter
  from the PATH.

### Terminal

- Ctrl+Shift+F (Cmd+F on a Mac) opens Find on the terminal you are in, and
  the program does not get the key. The menu item shows the key. The phone
  keeps its own Find.
- With Screen reader mode off, a screen reader on a terminal hears "To have
  its output read, turn on Screen reader mode in Settings, Terminal."

### Performance

- The first script every window loads is 35.1 KB compressed instead of 42.2
  KB, and the phone's first load 50.7 KB instead of 53.8 KB.
- The window lets go of each file, diff and history read, and each finished
  Find in files, once it has read it. Before, they stayed in memory until the
  window reconnected: 300 after opening 60 projects, where now there are
  none.

## v1.0.29

A large review opens in a fraction of the time, and its comments stay on
their lines when a commit only moves them. Previous comment and Next comment
step through a review on the computer and the phone. A folder of repositories
opens faster, the window finds its host sooner after a restart, and errors
say what to do next. It is a normal update from v1.0.28.

### Reviews

- A review of more than 1,500 lines draws each file's name and Viewed box at
  once, and a file's lines as it comes near. A review of 1,000 files opens in
  0.7 s instead of 3.4 s. Every file's name stays in the page, so a screen
  reader lists them, and the keys between files and changes work as before,
  drawing a file when they reach it. Ctrl+F draws the whole review first, so
  the browser's find reads all of it.
- A comment follows its lines when a commit only moves them, such as when an
  agent adds lines above, and is sent to the session with the lines where
  they are now. It shows as outdated only when its lines changed or went.
- A draft comment on a file that is no longer among the branch's changes is
  listed as outdated with the rest. Before, it was dropped from the page
  though it was still sent.
- The comments bar has Previous comment and Next comment, with "Comment 2 of
  5" once one is reached, and Alt+Shift+Down and Alt+Shift+Up do the same in
  the branch's diff. Each says where it went, such as "Comment 2 of 5, on
  src/a.ts:12.", and outdated comments come last. On the phone, the file the
  comment is in opens.

### Starting up

- A folder of repositories reads each repository without asking git which one
  a folder belongs to. With 20 projects of 5 folders of 4 repositories, the
  first screen came in about 800 ms instead of about 950 ms, with 22 git runs
  instead of 30.
- After the host restarts or updates, the window on the same computer tries
  it again at 0.25 s, 0.5 s and 1 s, instead of 1 s, 2 s and 4 s. A host back
  after 1.2 s is reached at 1.75 s instead of 3 s.

### Errors

- A failure on the host says "Something went wrong on *machine*. Try again.
  If it happens again, the host log, under Settings, Help and logs, has error
  *id*" in files, search, sessions and terminals, git, review and worktrees,
  settings, pairing and the debugger. Before, many of these showed "something
  went wrong" in lower case, with no next step and no word of the log. A
  Watch device's refusal says "Only an Owner device can do this".
- Text typed into a session whose Enter did not arrive says to press Enter
  there.

### Fixes

- A host started with `GIT_DIR`, `GIT_WORK_TREE` or `GIT_COMMON_DIR` set, as
  from a git hook or a shell inside a rebase, no longer runs its git commands
  on that other repository.

### Security

- A connection that has not said hello within 30 seconds is closed, and a
  stream opened as its connection ended can no longer hold the connection
  open.
- On Windows, a file name with < > " | ? * or a control character is refused:
  "A name cannot contain < > " | ? * or a control character".

## v1.0.28

Permission mode starts on your own Claude Code setting and names each mode in
words. The phone no longer buzzes for a session you are answering at the
desk, and notifications go away once the session is answered. Large reviews,
large files and long session lists are faster, merges run fewer git commands,
and a merge refuses if the project's branch moved after you reviewed it. It
is a normal update from v1.0.27.

### Permission mode

- New session and the phone's Start show "Your setting (recommended)", with a
  line on what it means: "Starts as your Claude Code settings say. With
  nothing set there, Claude asks you before edits and commands they do not
  already allow." More modes opens the full list. A mode already chosen keeps
  the list open.
- The modes are named in words with their Claude Code names after: "Ask first
  (default)", "Accept edits (acceptEdits)", "Plan first (plan)", "Automatic
  check (auto)" and "Don't ask (dontAsk)". Each line says what Claude Code
  does, such as "A model checks each action that would ask you, and allows or
  blocks it in your place."

### Notifications

- While an Owner window has the focus, a push to the phone waits 30 seconds,
  and is not sent if the session was answered or came on screen meanwhile.
  Before, the phone buzzed for something you had already handled at the desk.
- A browser notification that a session needs you closes once the session is
  answered, on the computer or the phone. So does the desktop app's on macOS
  and Linux; Windows has no way to take one back, so there it stays until
  dismissed.

### Performance

- Marking one file of a 1,000-file review as viewed takes 11 renders and 7
  ms, where it took 23,000 renders and 185 ms. Starting a comment takes 7
  renders.
- Typing in a 50,000-line file no longer reads the whole file at each key:
  the line count is kept with each edit, the run marks in the gutter are
  found again 300 ms after typing pauses in files over 5,000 lines, and the
  file is no longer encoded in full at each pause to learn it is too large
  for its language server.
- With 3,000 sessions, placing helpers under their sessions takes 0.5 ms
  instead of 45 ms, and ordering the Sessions list 0.9 ms instead of 8.3 ms.
- A merge preview runs 17 git commands instead of 23, and a branch summary 7
  instead of 9. A merge no longer reads its merge summary twice. On Windows
  each git command costs about 130 ms.

### Merging safely

- A merge reads the project checkout's commit again just before merging, and
  refuses if it moved since the review. Before, a commit made there in the
  meantime was merged into without being reviewed.
- Merging your unsaved text with a changed file refuses when either version
  already holds conflict markers: "One of the versions already has conflict
  markers, so they cannot be merged here. Compare them instead".

### Keyboard and screen readers

- A screen reader in the editor hears "Tab indents. Press Escape, then Tab,
  to move on from the editor. F6 moves to the next part of the window." The
  shortcuts list has "Escape, then Tab".
- The focus ring shows on a picked line in a diff and on the chosen accent
  colour. Before, their own outline hid it.

### Fixes

- The Sessions list indents helpers of helpers two steps at most, as the
  phone does, so a deep team leaves room for the names.
- A debug run of a Node.js program always reports the program's exit code
  when it ends.
- The desktop app ignores a damaged window size file instead of opening a
  window of that size.

## v1.0.27

A file that changed on disk while you had unsaved edits can now be merged
with them, and taking the disk version can be undone. A file an agent renames
is followed to its new name, and one with unsaved edits says where it went. A
host that runs for weeks no longer grows on disk and in memory with the
projects it has forgotten. It is a normal update from v1.0.26.

### Files changed on disk

- "Changed on disk" ([when a file changes on
  disk](editor.md#when-a-file-changes-on-disk)) has Merge beside its other
  choices. It merges your unsaved text with the disk version from the text as
  you opened it: changes to different lines are both kept, and the result
  stays unsaved, with "Merged your unsaved text with the disk version. Check
  it, then save" and Undo.
- Where both changed the same lines differently, the file's tab shows the
  merge view git conflicts use, with "Your unsaved text", "As you opened it"
  and "On disk"; on the phone, its list of blocks. Done gives the file back
  to the editor once no markers are left, and Cancel merge puts your unsaved
  text back. Until then saving says "Finish the merge first: Done takes you
  back to the file.", so markers never reach the disk.
- Use disk version now says "Your unsaved text was replaced by the disk
  version", with Undo, which puts your text back as unsaved edits. Before,
  the text was gone, also on the phone.

### Files an agent moves

- When an agent renames an open file with `mv` or `git mv` and nothing is
  unsaved, the tab follows it to the new path, with its caret and undo.
  Before, it said "Deleted on disk" and offered to restore the old file.
- A file with unsaved edits says "Moved on disk" and "The file was moved to
  *path* while you had unsaved edits.", with Follow it there, which opens the
  file there with your edits still unsaved over it.
- A rename that arrives as a delete and, within 3 seconds, a new file with
  the same text is taken as one rename.

### New session

- Role says what a role is: "A role gives the session a briefing to start
  from, and says whether it may start helpers." Choosing one that can start
  helpers says it starts a team and moves the session to the project folder,
  as Start a team does. Before, on the computer such a role still started in
  a new worktree.
- Effort says what it changes: "How much Claude thinks before it acts. Higher
  is slower and uses more of your usage. Your setting is Claude Code's own."
- Both are said on the computer's New session and the phone's Start.

### Long-running hosts

- When the host forgets a closed project, past the 100 it keeps, it now also
  forgets that project's checks and their logs, its last test run and its
  debugger state. Before, they stayed on disk and in memory for as long as
  the host ran.

### Performance

- The phone's first load is 52.6 KB compressed instead of 55.6 KB, and the
  first script every window loads is 41.6 KB instead of 44.4 KB.

## v1.0.26

Team has a message box for each running helper, on the computer and the
phone, and the phone can end a helper and offers Team before there is one. A
manager that ended or was closed while its helpers worked keeps its place and
their answers. The desktop window opens where it was, and says when it is
still running in the tray. On Windows, files in OneDrive are read as files,
without downloading a whole online-only folder, and a project folder too long
for Windows says so. It is a normal update from v1.0.25.

### Team

- A running session's detail in Team has a message box, "Message to *name*",
  with Send. What you send is typed into its session as soon as it waits at
  its prompt, after anything queued, and Team stays where it was. Its reply
  is in its session.
- A manager that ended while its helpers ran says that they are still at work
  and that their answers are kept for when it is resumed. Before, it read as
  "waiting on" them.
- A manager closed while its helpers work stays in the tree as "A closed
  session", with its helpers under it and their answers where they were.
  Before, the helpers moved to the top as if no one had started them, and
  their answers could not be read.

### Phone

- Before any helper exists, Team is the last row of the session list, "Start
  a team: a manager session splits the work among helpers". Its screen has
  Start a team, which opens Start with the manager role chosen and New
  worktree off. With no role that can start helpers, it says "No role can
  start helpers. Roles are made in Team on the desk." A Watch device sees
  Team only once there is a team.
- A running session's row in the team opens to the same message box, and End
  *name*, which asks first. A Watch device has neither.
- On Start, choosing a role that can start helpers says "This starts a team:
  the session can start helpers on branches of their own, each with your
  approval. It works in the project folder." and turns New worktree off, as
  Start a team does on the computer.

### Phone accessibility

- A notice that a session needs you is read by VoiceOver and TalkBack when it
  appears. Before, a screen reader could miss it.
- Under a high-contrast setting, the chosen project filter, tab, Ctrl key and
  selected rows show in the system's highlight colour, and the waiting,
  finished and failed dots keep their colours, ringed in the system's text
  colour. Before, they all looked alike.
- Lines grow with a larger text setting, so they no longer run into each
  other, and on a phone held sideways the title has room beside the status
  words.
- In the team, a screen reader hears "started by *name*" for each helper, at
  every level. Before, the first two levels sounded like one flat list.

### Desktop app

- The window opens where it was last, maximised or not, in the same run or
  after a restart. If that screen has gone, or too little of the title bar
  would be on one, it opens in the middle of the main screen at a size that
  fits. Before, it opened at 1440 by 900 every time.
- The first time you close the window, a notification says "Flockdeck is
  still running" and "It stays in the tray to tell you when a session needs
  you. Quit it from there." On a Mac it says the menu bar. It says so once.
- When the host does not start, the window says "Flockdeck's host did not
  start", with the error and "Flockdeck keeps trying to start it, and this
  window shows Flockdeck as soon as it does." Before, it showed the bare
  error on a white page.

### Windows

- Files in OneDrive and other cloud folders are read as files. Before,
  wherever Windows marked them, the editor, search, compare, history and the
  rest treated them as something other than a file.
- Search, folder compare and local history pass over online-only files, so
  they no longer download a OneDrive folder. Opening, copying or diffing one
  file still reads it.
- In a folder whose path is longer than Windows allows a program to start in,
  git, terminals, sessions, language servers, checks and tests say "Windows
  cannot start a program in *folder*: its path is *n* characters long and the
  most it allows is 258. Move the project to a folder with a shorter path".
  Before, they said only "The directory name is invalid".

## v1.0.25

A session that ran out of Claude usage can download a local model from its
own notice, and Wait says what happens next. Git's messages are read the same
in any language, and a diff's hunks can be staged, unstaged and reverted by
key. Team says which helpers a manager is waiting on. On Windows, saves and
merges wait out a virus scanner holding a file, and the host no longer leaks
a handle for each terminal and session. It is a normal update from v1.0.24.

### Out of Claude usage

- When the provider picked to continue on is local and its model is not
  downloaded, or its download failed, the notice has Download model and shows
  the download's progress. Continue waits until the model is there, saying
  "Download its model first" or "Its model is still downloading".
- Wait now says "Waiting for Claude's usage to reset at *time*. Send the
  session a message then to carry on.", with Continue elsewhere instead to
  choose a provider again.
- Moving a session to another provider asks first when memory is low, as
  starting one does, with Start anyway and Cancel.
- A refusal says what to do next by what you were doing: "Ollama is not
  installed on this computer. Get it from ollama.com, then move the session
  again." for a move, and "...then start the session again." for a start.
  ollama.com is a link, in the move's error and in the provider's status.

### Git

- Every git command Flockdeck runs speaks English, so a failed push, pull,
  fetch or checkout under a German or French git gets the same plain
  explanation and next step as in English.
- Once Ctrl+F7 reaches a hunk in a diff, S stages it, U unstages it and R
  reverts it, asking first as Revert does. The hunk names its keys on hover
  and to a screen reader.

### Team and roles

- A session that is not working and has helpers still at work says "waiting
  on" them by name in the Team view and graph, until each answers or ends.
  Before, it read as idle.
- A role's dialog says what "Can start helpers" does ("A session in this role
  can start helpers to take parts of its task, each with your approval. A
  manager needs it.") and what the briefing is ("Instructions every session
  in this role gets before its task, such as what it may change and how it
  reports back.").

### Settings

- Each list in Settings marks its default, such as "30 days (default)": the
  terminal font size, cursor and scrollback, and the local history limits.

### Desktop app

- Links to other sites, and links in terminals, open in the system browser.
  Before, on Windows they opened a bare window with no address bar, and on
  macOS and Linux they did nothing.

### Phone

- Files search finds names on the host as you type, as Search on the computer
  does since v1.0.24.

### Windows

- Saving a file, and the merge's rewrite of conflict markers, wait while a
  virus scanner or indexer has the file open, instead of failing.
- The host no longer keeps a handle open for each terminal and session it has
  ended. Before, after 2,000 rounds of opening a window, a session and a
  terminal, it held 4,331 handles; now the count stays at about 340.

## v1.0.24

A settings file the host could not read is set aside with a notice that says
what was reset and where the old file is. Searching file contents and opening
files by name are much faster in large repositories, and Search reaches every
file. Debug, Problems and Tests can copy what they show, run configurations
can be saved as new ones, the TODO view has a filter, and failed pushes and
pulls say why. The phone keeps what you type on a card through a reload. It
is a normal update from v1.0.23.

### Damaged settings files

- When the host cannot read one of its files, such as the session list or the
  run configurations, it moves the file aside and starts without it, as
  before. Now an Owner window, on the computer or a phone, shows a notice for
  each one: what was lost, such as "Your session list was damaged and has
  been reset.", and "The old file is kept at *path*." On the computer it has
  Open folder; everywhere it has Dismiss. The notice stays until it is
  dismissed, also through a restart.
- `flockdeck doctor` warns about each file moved aside: "Flockdeck started
  without it. Open it if you need what it held, then delete it."
- The record of which session made each commit, and the desktop app's
  notification settings, are now kept aside when damaged too, instead of
  being written over.

### Search

- [Find in files](editor.md#find-in-files) asks git which tracked files hold the text, then reads only
  those. In a repository of 100,000 files, a search for text in no file took
  20 s instead of 46 to 72 s, the first hit of a rare text came after 0.2 s
  instead of 5.9 s, and a pattern took 20 s instead of 46 s. The hits are the
  same as before.
- Search (Ctrl+P) finds files on the host as you type, those git tracks
  first, and reaches every file. In a repository of 105,000 files it used to
  stop at 28,872 names after 5 s. Now the first names come after 0.2 s and
  each query after the first takes 60 to 140 ms.

### Debug, Problems and Tests

- A frame in the Debug view has Copy frame and Copy stack in its menu, each
  with the function and its file and line.
- A problem has Go to the problem and Copy problem in its menu. Copy problem
  copies its file, line, column, source and whole message, as a compiler
  prints them. A message of several lines shows whole when you point at the
  row.
- A test in the Tests view has Run again, Go to the test and Copy name in its
  menu.
- Each menu opens by right-click or the menu key.

### Run configurations and TODO

- Editing a run configuration offers Save as new, which saves the dialog as a
  new configuration named "*name* copy", unless you renamed it, and leaves
  the original as it was.
- The TODO view has "Filter TODO items", which keeps the items whose text or
  file has every word typed. "No TODO items match the filter." comes with
  Clear filter.

### Git

- A failed push or pull says why, with the next step: the remote has commits
  you do not have, git could not sign in, the remote was not found, or it
  could not be reached. Only a push refused for being behind offers Pull,
  then push.
- When git refuses to check out a branch over your uncommitted changes,
  Flockdeck asks "Stash your changes and check out *branch*?". Stash and
  check out stashes them as "Before checking out *branch*" and checks the
  branch out. The stash waits in Stashes, to apply on either branch.
- Ctrl+Enter (Cmd+Enter) anywhere in the list of changed files moves to the
  commit message. A second press commits.

### Phone

- A card's own answer, its reason for denying, and the own words for each of
  several questions are kept on the phone until the request is answered, so a
  reload after a long sleep or an update no longer loses them.
- When the computer does not answer, the page says "Check that it is on,
  awake and online. Still trying." Before, it read as if you had to press
  Retry.

## v1.0.23

Search finds the settings a new user asks for in their own words, a Claude
Code too old to run has an Update Claude Code button, and a phone just
verified is offered Owner in the same step. The [phone](phone.md) answers
several questions and multi-select questions, with its cards at the bottom
of the screen. A window left open offers a reload after an update, and
finished helpers no longer keep their worktrees after a merge. It is a normal
update from v1.0.22.

### Getting started

- [Search](keys.md) finds Claude's sign-in by "sign in", "log in" or "login",
  which before led to starting Flockdeck at sign-in. "default model" and
  "default provider" find the project's model and provider for new sessions,
  "start at login" finds starting Flockdeck when you sign in, and "sound" or
  "do not disturb" find system notifications.
- When Claude Code is too old for Flockdeck, the banner has Update Claude
  Code, which opens a shell in the dock and runs the update, as Settings
  does. On the phone it still names the command to run on the computer.
- Verifying a phone's safety code moves straight on to making it an Owner,
  with what that allows. Cancel leaves it Watch. Before, it stopped at Watch
  and Make Owner in Settings > Devices asked for the codes again.

### Phone

- A question card with several questions, or one that takes several
  choices, is answered on the phone as one form: each question with its
  choices, a single choice or your own words for a single-select, any of the
  choices for a multi-select. Send answers waits until every question has an
  answer. Before, such a card sent you to the terminal.
- A host from before this release says "Update Flockdeck on *machine* to
  answer several questions from here."
- A session's cards sit at the bottom of the screen, above Show the
  terminal, so Allow and Deny are in reach of the thumb on a tall phone. More
  than a screen of cards still scrolls.
- A merge from a session's branch screen that stops on conflicts opens the
  first conflicting file over the branch, with Back to the branch. Before,
  the card's Open buttons there did nothing.
- The phone's first load is 53.6 KB compressed instead of 60.0 KB, as its
  dialogs and notices load when the first one is needed.

### After an update

- A window that comes back into view after Flockdeck was updated says
  "Flockdeck was updated since this page opened. Reload to use the new
  version." with a Reload button. It never reloads by itself and offers once
  a page.

### Worktrees and helpers

- When every session in a worktree has finished its turn, the merge's option
  to remove the worktree names them: "End *helper*, then remove the worktree
  and its branch after merging". It ends them and removes the worktree in one
  step. A session still working or waiting is left alone, as before.
- The status bar counts the worktrees Flockdeck made that no session runs
  in, such as a helper's that was ended without merging, and opens
  Worktrees, where each can be merged, removed or discarded. Worktrees made
  by hand are not counted.
- When a merge leaves another worktree predicted to clash with the project
  folder's branch, the notice says to rebase that worktree onto the branch
  and resolve the conflicts there before it merges. Before, it said to merge
  one first, which the base branch cannot do.
- A merge that stops on conflicts has "Ask *session* to resolve them" and
  Abort merge... on its card, beside the list of files, on the computer and
  the phone. Abort merge puts the project folder back as it was before the
  merge.

### Performance

- [Find in files](editor.md#find-in-files) opens each folder once instead of
  once for every file below it. In a project of 100,000 files, reading every
  file took 1 min 19 s instead of 2 min 7 s, and a search with no match
  1 min 11 s instead of 1 min 34 s. Each file is read into one buffer, so a
  search allocates about 205 MB as it goes instead of 820 MB.

### Fixes

- Changes with more than 10,000 changed files says "Too many changed files
  to list: commit or ignore some to see them here". Before, from about
  11,000 changes in a large repository, it said only "The answer is too
  large to send".
- A few messages say what to do next: a file Flockdeck may not open or
  change says to check its permissions, and resuming a conversation that is
  already open says to switch to it in Sessions.

## v1.0.22

An Owner [phone](phone.md) can set what the project and its roles run on,
empty lists offer the way back, notifications say what a session needs and
stay off the phone while you watch the session at the desk, a hidden window
does no work, and phones download much less after an update. On macOS,
ending a session also ends what a closed pane's shell left running. It is a
normal update from v1.0.21.

### Security

- Flockdeck is built with Go 1.27.5, which fixes known problems in the HTTP,
  TLS, certificate, JSON and HTML template code it uses.

### Phone

- More has a section under the project's name with the project's provider
  and model for new sessions, and a row for each role that opens the role's
  provider and model. They work as the desktop's do.
- A Watch device sees what new sessions run on, and "Only an Owner device can
  do this: change what it runs on."

### Empty lists

- When a filter or search leaves the git log, Problems, TODO items, the file
  structure, the audit log or the conversation search empty, a button beside
  the message brings everything back: Clear filters, Show every kind, Show
  the whole project, Clear filter or Clear search.
- Empty Stashes says what a stash is, with Open Changes. Empty checks say what
  a check is and that they are listed in .flockdeck/checks.json. An empty
  project history says when a version is kept.
- The phone's Review in a folder that isn't a git repository says that Review
  needs git and that sessions and files still work.
- Problems with nothing to show says what it lists.

### Notifications

- A notice about a waiting session says what it needs, as its row does:
  "Fixes asked a question", "Fixes wants a plan approved" or "Fixes wants to
  use Bash", instead of naming the tool.
- A phone gets no push about a session you have on screen at the computer or
  in an Owner window, whatever the kind. Before, only the waiting push was
  held back.
- The desktop app's notice, badge and tray count a session that ran out of
  Claude usage as needing you, under the same switch as a waiting session.
- Tapping a push that a session ran out of usage opens that session at its
  question.
- Helpers finishing within a few seconds of each other sound the desktop
  app's notice once.

### Performance

- A window hidden for 10 seconds, such as a background tab or a phone with
  its screen off, gets only the events its title, badge and notifications
  show. It draws no views, writes no terminal output and stops its clocks
  until it is shown again, then reads everything in one round trip. With 10
  busy sessions, a hidden window makes no requests and no renders, where
  before it made 54 requests and about 13,000 renders a minute.
- After an update that leaves the encrypted channel alone, a phone downloads
  about 80 KB instead of 1.9 MB.

### macOS

- Ending a session ends every process in its terminal's session, including
  jobs a closed pane's shell left running after the shell had gone.

### Accessibility

- Secondary text on a selected row, such as a picked commit's author line or
  the current debug frame's file and line, is light enough to read against
  the selection.
- A screen reader hears a session's state once ("working", then "waiting:
  Bash") instead of every tool it runs.

### Fixes

- A session that started while the session list was being read again no
  longer goes missing from the list until the next read.

## v1.0.21

Phones and browsers draw their first screen sooner, a busy terminal keeps up
on a slow link, and [Search](keys.md) finds every action and row menu, also
by the other words people use for them. It is a normal update from v1.0.20.

### Faster first screen

- A phone or browser asks for its first reads together with its first
  message to the computer, a round trip sooner. On a link with 100 ms round
  trips, the first screen draws in 251 ms instead of 377 ms.
- One that connects to an older Flockdeck asks again as before. A Watch
  device asks for nothing early that only an Owner device can read.

### Terminals on a slow link

- A busy terminal sends its output at most once every 16 ms, and the first
  output after a quiet spell goes at once, so typing is not held back.
- A phone or browser that falls more than 128 KiB behind a terminal skips to
  the latest output. The terminal shows "[Skipped ahead to the latest
  output]", then the last 16 KiB.
- A phone or browser that opens a terminal gets its last 64 KiB, after
  "[Earlier output not loaded]" when there was more. Desktop windows still
  get all of it.
- On a 1 Mbit link with 100 ms each way, a build printing 5,000 lines a
  second stays 1.7 s behind instead of falling more than 20 s behind, and a
  busy terminal is live in 0.6 s instead of 4.9 s.

### Finding things

- Every action with a key is in Search, with its key, by the name the key
  has in Help and Settings. Save, Split right and the shortcut list are among
  those added.
- Search finds actions by other words for them: "stop" or "kill" finds End
  session, "delete" finds Remove, and "preferences" finds Settings.
- The menu of the row in hand in Files, Changes, Worktrees, the git log,
  Projects, Sessions, Scratches, All changes and Team is in Search while the
  view is on screen.
- Help lists F1, which opens it, and Go to line in the desktop app, Ctrl+G
  (Cmd+L on a Mac).
- A button with a key shows the key when you hover over it, as the tool
  stripe's buttons do.

### Phone

- More has an All settings row, which says what the desktop layout's
  Settings has and opens it there.
- On a Watch device, More says "Only an Owner device can do this: pair
  devices, change providers, update Flockdeck."

## v1.0.20

Flockdeck marks a session that [may be stuck](sessions.md#a-session-that-may-be-stuck),
says errors in plain words with what to do next, loads the phone and the
desktop faster, and makes [local models](settings.md#add-a-local-model-with-ollama)
easier to set up. On macOS it fixes a check that kept pairing links out of
Flockdeck's terminals. It is a normal update from v1.0.19.

### Security

- On macOS, the check that keeps pairing links and join codes out of
  Flockdeck's own terminals always found no Flockdeck terminal, so a session
  could print a link or code and read it. The check now works on macOS, as it
  does on Windows and Linux.

### Stuck sessions

- A working session that writes nothing to its terminal, sends no hook events
  and uses no CPU for 7 minutes reads "may be stuck" on its row, its tab and
  the phone. The session's tab and the phone show "This session may be stuck"
  with Restart and End. Restart resumes the conversation.
- After 10 minutes the session is listed under Needs you in the tray, counted
  in its badge, and a push goes to devices that ask to hear about sessions
  waiting on you.
- The mark goes as soon as the session writes, sends an event or uses CPU.
  Flockdeck never restarts or ends a session on its own.

### Plain errors

- Errors from the network, missing programs, file permissions, timeouts and
  unreadable answers are said in plain words with the next step. A server
  that can't be reached is named by its address alone, never its full URL.
- When something goes wrong inside Flockdeck, the message says to try again
  and gives the error's id, which the host log under Settings > Help and logs
  has.

### Local models

- Each Ollama refusal says the fix: get Ollama from ollama.com, lower the
  context length or choose a smaller model, close programs that use a lot of
  memory, check the model name at ollama.com/library, or choose another port.
- The Ollama form says to take a model name with its size from
  ollama.com/library, then save and choose Download model. Context length
  says that a longer context takes more GPU memory.
- Download model stays the main button after a download fails, until the
  model is there.
- Screen readers hear that a model is downloading once, not at every percent.
- Move back tries every session and names each one that is refused.
- With more than one provider, the out-of-usage card's button names the
  provider you picked.

### Diff navigation

- On the desktop, Ctrl+F7 and Alt+Down say where they land, such as "Change 2
  of 5, in a.go." or "File 3 of 4: b.go.", and Review says when there are no
  more changes that way.
- On the phone, an open diff in Review has Previous change, Next change,
  Previous file and Next file, also in a folder of repositories.

### Performance

- The phone's first load is 58.8 KB, down from 60.3 KB. The panes, tab
  layouts and dock shells load only in the desktop window.
- An editor and the status bar redraw only for their own diagnostics, and a
  burst of diagnostics is applied in one go: 3,000 files take 79 ms instead
  of 4.1 s.
- Review counts a diff's hunks once.

### macOS

- Session CPU and memory and the stuck mark work on macOS. Before, macOS
  sessions were left out of both.
- Ending a debug session on macOS stops the debug adapter and the program.

### Fixes

- A merge whose worktree could not be removed afterwards says that it merged
  and that the worktree is still there, and the dialog closes.
- A Stage, Unstage or Revert the host refused is forgotten, so the diff no
  longer says it was done when it next changes.
- Rename project closes once the project is renamed.
- A session at its usage limit counts as waiting everywhere, as its dot
  shows.
- Two test runs or debug sessions started together no longer leave one
  running.
- A debug session whose adapter crashes ends with "the debugger stopped
  unexpectedly".
- On Windows, a save refused by controlled folder access says so and where to
  allow Flockdeck, git and Claude Code.
- An env file that starts with a byte order mark is read.

## v1.0.19

Flockdeck tells you at once when a device is [added by
email](pairing.md#pairing-by-email), and lets you confirm it at the computer.
Setting up remote access and pairing a phone take fewer steps, and the first
run says what is missing and how to fix it. The phone does less work over the
relay and loads faster, and a set of rough edges on the desktop and the phone
are fixed. It is a normal update from v1.0.18.

### Pairing by email

- When a device is added by email, every Owner device with push on is
  notified, whatever its other push switches say. The push carries no
  content, and tapping it opens the phone's device list.
- The desktop app shows a system notification, "A device was added by
  email", and the window's notice names the device and offers Remove.
- Settings > Devices marks the device "added by email" until someone at the
  computer presses Confirm..., compares its safety code and ticks The codes
  match. It stays a Watch device. A device can't confirm another.
- On a browser paired by email, the desktop stays unconfirmed until you check
  that the safety codes match and press The codes match.
- `flockdeck remote notices` says "was added by email" for these.

### First run

- A Claude Code older than Flockdeck needs is named on the first screen, in
  New session and on the phone's Start, with the fix: run `claude update`,
  then choose Check again.
- With no git on PATH, Flockdeck says to install git instead of showing the
  system's error.
- If Claude Code was installed in a folder Flockdeck can't see yet, the
  banner says to restart Flockdeck.
- Pair a device, in the tray and the Mac menu, opens Remote and account while
  remote access is off. The first screen has a "Use Flockdeck from your
  phone" link that does the same.
- [Turning remote access on](first-run.md#remote-access) opens the relay's
  page in your browser to enter your email address.
- Once remote access is on, the Remote and account page has [Pair a
  device](pairing.md). Devices shows a banner with a Remote and account
  button while remote access is off.

### Phone

- Tapping a push about a permission request opens the session on its Allow
  and Deny card, even on a slow connection.
- With five or more sessions, the list offers Find a session.
- Queue says Queueing... while the prompt is on its way, and Send waits for
  it.
- A request card that lost its connection while answering can be answered
  again once the phone reconnects.
- A long diff scrolls with the page and wraps long lines, and the file's row
  stays at the top while you read.
- Start always offers Role, with No role.

### Remote performance

- The phone is sent only the events it shows. Diagnostics, debugger state,
  runs, tests, templates and the like no longer reach it until a view that
  reads them opens.
- After a phone wakes and reconnects, a list that changed while it was away
  comes as a patch, not whole. A git status of 10,000 changes takes 106 bytes
  instead of 770 KB.
- A session's changes carry its list of touched files only when the list
  grows, and usage updates go out at most once a second.
- Messages queued together go over the relay in one write.
- The phone loads less before its first screen.

### Desktop performance

- The window draws a session's views again only when that session changes,
  not when any session does.
- The command box, the first-project page and the usage popover load the
  first time they show, so the window opens with less to load.
- With Claude Code 2.1.345 or later, hook events are posted to Flockdeck
  directly instead of starting a process for each one.
- The list of earlier conversations keeps the titles it has read and reads a
  transcript again only when it changes.
- Session state is written to disk in the background, at most every 300 ms.
- Windows and the phone asking for a checkout's git status at the same time
  share one run of git. In a large repository whose files were just touched,
  statuses are fast again once its sessions are idle.

### Fixes

- New session no longer starts while an attached image is still uploading:
  Start waits, with "Waiting for the image to upload". Attach image on the
  desktop and Attach photo on the phone say Uploading... until the picture
  reaches Claude.
- New session and the phone's Start are dimmed with the reason when the host
  would refuse the settings chosen, such as a Claude Code too old for the
  chosen effort, instead of refusing after Start.
- The phone's Interrupt is dimmed while Claude is not working, as the
  desktop's is.
- [Rewording a commit](review.md) whose full message could not be read says
  so, and keeps only what is shown. Choosing reword again tries the read
  again. Before, the commit's body was dropped without a word.
- The phone's Changes says why a diff could not be read, instead of showing
  Reading... indefinitely.
- On the phone, Sessions narrowed to a project with no sessions says so,
  naming the project, and its New session starts in that project.
- New session's first message and Start say that Ctrl+Enter (Cmd+Enter on a
  Mac) starts it. In Confirm merge's Ask for changes box, Ctrl+Enter sends
  the request instead of opening the merge confirmation.
- A session's header wraps in a narrow tab, and a long folder or file name
  ends in an ellipsis.
- The audit log's filter covers every action, grouped by kind, including
  providers, helpers, runs, tests, the debugger, branches and the account,
  and each line is in words.
- Forgetting a desktop on the Remote and account page says why if it fails,
  and can be tried again.
- The API key dialog says that sessions started after saving use the key,
  and running ones keep theirs until they restart.
- Screen readers hear status changes such as Uploading..., test results and
  search counts. A terminal tells them that F6 leaves it. A switch that can't
  be changed stays reachable and says why.
- Sessions whose Claude Code ended together, as when the computer runs short
  of memory, start again one at a time, each after a memory check.
- A restart or provider move that fails closes the old process's permission
  request instead of leaving it open on the phone.
- A session whose folder was removed says "its folder is gone" when it can't
  start again.
- The install scripts refuse a download mirror that isn't https.
- Settings pages are named the same way everywhere, as Settings > Devices.

## v1.0.18

Sessions can run on a [local model or another Anthropic-compatible
server](settings.md#providers), and Flockdeck tells you [when Claude's usage
runs out](sessions.md#when-claude-runs-out) and offers to carry on locally.
The [phone](phone.md) can do both. It is a normal update from v1.0.17.

### Providers

- Settings has a Providers page. A provider is a server Claude
  Code runs against in place of Anthropic: a local Ollama, or an
  Anthropic-compatible service. Its token stays on the host and is not shown
  again. Test says whether the server answers.
- A new session, a role and a project can each name a provider. The session's
  choice comes first, then the role's, then the project's. On another
  provider you type the model by name, with the models its server lists
  offered as you type.
- For a local provider, Flockdeck runs Ollama on a port of its own with the
  context length and cache settings you choose. It loads the model only when
  the whole model fits in GPU memory, and stops the server once its sessions
  have ended and it has been idle a while. Download model fetches the model
  when you click it. Ollama itself is not installed by Flockdeck.
- Sessions on another provider show its name in the Sessions list and the
  session's header, and don't need Claude Code signed in to Anthropic. A
  session that starts a helper can name the provider it runs on.

### When Claude runs out

- A session whose turn stops because Claude's usage limit or credit has run
  out says so, with the reset time when Flockdeck knows it. It offers
  Continue locally, which starts the session again on another provider and
  resumes its conversation, and Wait. Nothing moves on its own.
- Once the limit resets, Sessions offers to move those sessions back to
  Anthropic.
- New session warns before starting on Anthropic while the limit is reached.
- Push has a new kind, Out of Claude usage, on by default. Desktop notices say
  so too, and a helper that runs out reports to the session that started it.

### Phone

- The phone can pick a provider and model on Start, shows provider names on
  sessions, and on an owner device lists, adds, edits, tests and downloads
  providers in More.
- The phone shows a session that ran out, offers Continue locally and Wait,
  and offers the way back once the limit resets.

### Smaller changes

- The browser client asks the browser to keep its paired desktops, so the
  browser does not clear them to free space.

## v1.0.17

A merge card can [discard a branch's work](sessions.md#review-a-branch) you
don't want, [ask the session that made the branch](review.md#review-an-agents-branch)
to resolve its conflicts, and merge a whole worktree set at once. The review
diff can [hide whitespace changes](review.md#review-an-agents-branch). It is a
normal update from v1.0.16.

### Review and merge

- A worktree Flockdeck made that still holds work, commits not merged or
  changes not committed, can be discarded from its merge card, its row in
  Worktrees and the phone's Review. The confirmation names the branch, counts
  the commits and files that go, and names the sessions that end first. Only
  the owner can discard. A worktree made by hand is never discarded.
- A merge card that predicts conflicts offers to ask the session that made
  the branch to resolve them. The session gets a prompt to rebase onto the
  branch it merges into and resolve the conflicts in its own worktree.
- After a merge that conflicts, the merge card lists each conflicting file
  with Open.
- A worktree set's merge card has Merge all. After one confirmation it merges
  each repository's branch into its own project folder, and stops at the
  first that fails, naming the ones not merged. A set with a branch that is
  blocked or would conflict is merged card by card.
- The files in a branch's summary, on the desktop and the phone, open the
  review diff at that file.

### Review diff

- The review diff can hide whitespace changes. Files changed only in
  whitespace are then not listed, and undo and line comments wait until
  whitespace is shown again. The choice is kept on the device.

### Smaller changes

- Removing a worktree right after merging it reads it again first, so it is
  no longer kept as not merged.

## v1.0.16

[Read](sessions.md#follow-your-sessions) opens an earlier conversation without
resuming it. The Sessions list can [group sessions by
state](sessions.md#follow-your-sessions) and says how long each has waited,
with one waiting count everywhere. A session can [start in several
repositories](sessions.md#start-a-session) at once, and a session whose Claude
Code ends unexpectedly starts again by itself. The [phone](phone.md) gains
Read, project names in a mixed list and the desktop's waiting count. It is a
normal update from v1.0.15.

### Reading earlier conversations

- Read opens an earlier conversation in a tab without resuming it: what you
  and Claude said, under a heading for each turn, with the tools Claude used.
  A long conversation loads a page at a time as you scroll.
- Resume, Fork and Export are at the top of it, and Open session once a
  session holds the conversation.
- Read is in Earlier, in its search results and in Session info.
- Session info's earlier conversations have Fork and Export as well as Resume.

### Sessions list

- The Sessions list can group sessions by state as well as by project: Waiting
  first, with the one that has waited longest at the top, then Working, Idle
  and Finished. Each row then names its project, and the window keeps the
  choice.
- A waiting session's row says how long it has waited, such as "waiting:
  question, 4 min ago", and the rows and Needs you move on together.
- The Sessions button, Next waiting, the tab's title and the app's badge show
  the same number of waiting sessions. A session of a closed project counts,
  and Next waiting reaches it once no other session waits.
- In a browser, the tab's title starts with how many sessions are waiting,
  such as "(2) Flockdeck".
- Needs you names the project and folder of each waiting session, so two
  sessions with the same name in different projects are told apart.
- Next session (Alt+Shift+J) goes through the sessions in the list's order
  when it is grouped by state.
- Filtering the Sessions list matches a project's name, so typing it shows
  that project's sessions.
- Fold all and Unfold all fold every group of the Sessions list at once.

### Several repositories in one session

- In a folder of repositories, New session and the phone's Start have Also
  work in, with a box for each other repository. A session started with some
  ticked gets one branch in each, in a worktree set, and each repository's
  branch is reviewed and merged on its own.
- A worktree in a worktree set is named by the set's folder and its
  repository, such as "orchard-login/api", in Worktrees, in Review on the
  phone and when it is removed.
- A session's worktrees in a set are listed in the order of their
  repositories' paths, as a helper's are.

### Sessions that come back

- A session whose Claude Code ends unexpectedly, as when it crashes or its
  process is killed, starts again by itself, resuming its conversation, and
  its notice says why. One that keeps ending stops after three starts in ten
  minutes and says so. Ending Claude Code with /exit leaves the session
  stopped.
- While Flockdeck starts sessions again after a restart, each one still to
  start says "Flockdeck is starting this session again" in place of its
  terminal, on the desktop and the phone, with no Resume to press. Its state
  reads "starting again".
- A session in a folder reached through a symbolic link resumes its
  conversation, and Earlier, Read and search find that folder's conversations.

### Phone

- Read in Start's Earlier opens a conversation over the list, a page at a
  time, with Resume, Fork and Export, as on the desktop.
- With several projects listed together, each session's line starts with its
  project's name, such as "orchard: asked a question".
- The Sessions tab counts waiting sessions as the desktop does, including one
  in a closed project, and its waited times move with the desktop's.
- A session that Flockdeck is starting again is listed with the working
  sessions and says "starting again".

### Smaller changes

- Restarting a session that is waiting for an answer says the question goes
  unanswered.
- On the desktop, Interrupt is dimmed while Claude is not working, and says
  so.

## v1.0.15

[Team](sessions.md#roles-and-helpers) lets you answer waiting helpers in any
order or all at once, and takes you through the finished helpers' branches
one after another. Flockdeck [asks before a new session](sessions.md#start-a-session)
would leave the computer short of memory, and the [phone](phone.md) offers
notifications, shows how long each session has waited and takes a typed
answer on a question card. It is a normal update from v1.0.14.

### Security

- A Watch device comparing files reads only files inside the project, not
  the rest of its repository. A file outside the project that a language
  server points to is not opened from a network share.

### Team and helpers

- Team lists each helper waiting for an answer with Start helper and Refuse,
  on the desktop and the phone, so several can be answered in any order.
  With two or more waiting, the question and Team also have Start all and
  Refuse all, which list the helpers and ask once.
- The question that asks to start a helper has Later, and Esc does the same:
  the helper waits in Team until you answer it. Only Refuse refuses it.
- Each answer a helper returned has Open session and Review branch beside it.
- Answers waiting to be read have a button such as Send to manager now, which
  gives the session its helpers' answers as soon as it waits at its prompt,
  rather than at its next turn.
- Review finished, then Next finished, in Team open the review of each
  finished helper's branch in turn and say which one is under review.
- A helper that ended without an answer reads "stopped without an answer",
  and the count at the top of Team says how many stopped.
- Right-click a session in Team for its menu: Rename, Session info, Review its
  branch, Merge its branch and the rest.
- In the Team tool window, a helper that has ended opens the Team page with it
  picked and what it returned.

### Review and merge

- [Confirm merge](review.md#review-an-agents-branch) lists the commits the
  merge takes in, newest first.
- A merge that would conflict has Rebase onto the branch on its merge card,
  such as "Rebase onto main...", so the conflicts are resolved in the
  worktree, not the project folder.
- Once no conflicting file is left, the merge's card in Changes has [Commit
  merge](review.md#when-git-stops-for-conflicts), which commits it with git's
  message, and the notice after the last resolved file offers it too.
- [Review comments](review.md#comments-for-a-session) can be sent while
  Claude works or asks a question: they go to the session's queue, after any
  prompt queued there, and Flockdeck types them once Claude waits at its
  prompt.
- In a review diff, a binary file and a rename with nothing else changed say
  so in place of lines.
- A session in the project folder has [Review its
  changes](review.md#review-an-agents-branch) in its menu, as one in its own
  worktree has Review its branch, and a review opens with the focus on its
  first change.
- A file marked viewed that has changed since reads "Changed since viewed",
  and the count of files viewed says how many have.
- The merge card of a worktree in a worktree set names the set's other
  repositories, each merged on its own card.
- A file too large to show that is outside the checkout, in a project folder
  inside a larger repository, opens in Compare at the two commits.

### Sessions

- When starting a session would leave less than 1.5 GB of memory free,
  Flockdeck asks first, under "Memory is low": it says how much memory is free
  and about how much a Claude Code session uses, with Start anyway and Cancel.
  Resuming or forking an earlier conversation asks the same, on the desktop
  and the phone. Settings, General, "Ask before starting a session when memory
  is low", turns it off.
- On a computer short of memory, a git command that could not start is tried
  once more a moment later, so a listing or a status is complete.
- The desktop window opens faster: tool windows and tabs load their code when
  they are first opened.
- A window that has shown many sessions over a long day uses far less memory.
  The terminals shown most recently keep their scrollback, and one shown
  before them opens again with its recent output.

### Getting started

- After installing Claude Code with its installer, [Check
  again](first-run.md#claude-was-not-found) finds it without restarting
  Flockdeck: Flockdeck also looks in ~/.local/bin, where the installer puts
  it.
- A project with no sessions says what would stop the first one, such as
  Claude Code not installed or not signed in, with the fix and Check again,
  before New session is pressed.
- A project with no sessions offers Resume only when it has an earlier
  conversation to resume.
- On the first screen, Connect to another machine says it opens
  app.flockdeck.ai in your browser.

### Phone

- The sessions list offers to notify the phone when a session needs you,
  under "Know when Claude needs you", with Turn on notifications and Not now.
  In Safari on an iPhone or iPad it says to add Flockdeck to the Home Screen
  first.
- Needs you says how long each session has waited, such as "5 min ago".
- A question card with one question takes an answer of your own under its
  choices, "Or your own answer" with Send answer, and sends it as typed, as
  Other does in the terminal. A question with no choices takes one too.
- Queue is offered while Claude is starting or asking as well as while it
  works, and reads Replace queued when a prompt is already queued.
- A terminal sized by another window has [Fit to this
  window](phone.md#one-terminal-in-two-windows), so a long answer can be read
  without typing into the session. The desktop has it too.
- Start session stays at the bottom of the screen while the form scrolls, so
  it is in reach with the keyboard up.
- Review says at the top how many branches wait to be merged, such as "2
  branches to merge", and tapping it goes to their merge cards.
- In Team, a helper more than two levels down is indented no further, and says
  which session started it, as "started by api".
- A drop of a few seconds, as when the phone wakes or changes network, shows
  only as "offline" in the line at the top. The band with Retry shows once the
  drop has lasted 4 seconds.

### Remote

- A pairing link that cannot reach Flockdeck Remote, or meets a limit, says so
  and to open the link again, instead of saying the link no longer works.
- A desktop that refuses the device, and a pairing that expires before it is
  verified, each say so by the desktop's name, and [how to pair
  again](troubleshooting.md#common-problems).
- Pairing by email says to wait a few minutes when it meets a limit, on
  opening a link as on asking for one, and names Flockdeck Remote when it
  cannot reach it.
- The remote page no longer stays blank when it cannot load. After an update
  it says to reload, with Reload; otherwise it says the page did not load,
  with Try again, which reloads it. A page open from before an update says the
  same when a view it has not opened yet cannot load.
- In a private window, where browser storage is closed, Email me a link shows
  only "Could not open browser storage. Pair from a normal window, not a
  private one.", without a connection error under it.
- A phone or browser on a newer Flockdeck than its desktop leaves out what the
  desktop's version lacks, such as Rename shell and the low-memory setting,
  and a typed answer or a file outside the project [says to
  update](troubleshooting.md#common-problems) Flockdeck on the desktop.

### Editor and terminal

- Go to definition, Find usages and the call hierarchy open a file outside the
  project, such as a standard library's source, at its line, [read
  only](language-servers.md#large-files-and-definitions).
- A tab's menu has [Reopen closed tab](editor.md#tabs-and-splits), which names
  the tab it brings back, and Search lists the last five closed tabs, also
  with no tab open.
- Paths in a terminal open at their line in the forms tools print them:
  `src/app.ts(12,5)` from tsc and MSBuild, `File "tool.py", line 40` from
  Python, and Windows paths with backslashes or a drive letter.
- A terminal's right-click menu has Find in terminal, which searches that
  terminal.
- A terminal scrolled up from its newest output shows Latest, which goes back
  to it, on the desktop as on the phone.
- Shells of the same name are told apart in the terminal's tabs, as "bash
  (2)". A shell tab's menu has Close other shells, and Rename shell..., whose
  name shows in every window until the shell is closed.
- With text selected, the status bar shows how many characters and lines, as
  "Ln 4, Col 7 (12 chars, 2 lines)", and with more than one caret, how many
  carets.
- Find in files marks the text that matched in each line it lists, and its
  Match case, Whole word and Regex buttons look the same as in Replace in
  files.

### Running and testing

- The [Debug view](editor.md#debugging-go) lists the project's breakpoints,
  before and during a debug session. A breakpoint opens its line, and Delete
  or its x removes it.
- While a program runs, the Debug view says how many breakpoints it can stop
  at, and with none, how to set one.
- Watches can be added before the program stops, and are read at the next
  stop. A watch whose value changed since the last stop is marked, and screen
  readers hear it.
- With nothing debugged or tested yet, the Debug and Tests views have a Run
  configurations button.
- The [run configuration](editor.md#run-configurations) dialog says, as you
  type the command, whether it can also run in the test runner and be
  debugged. Its folder field is "Folder to run in, inside the checkout".
- On a Watch device, the Tests view's Rerun on save says why it is off.

### Settings

- Settings has [Editor, Terminal and Keys](settings.md) pages of their own,
  taken out of General, which keeps Appearance, Layout, Startup, Sessions and
  Local history.
- [Search in Settings](settings.md) opens the page on the setting it found,
  marks it a moment and puts the focus on it.
- Search in Settings also finds a setting by other words for it: theme finds
  Accent, keybindings finds Keyboard shortcuts, and format on save finds the
  project's reformat setting.
- Search in Settings finds a keyboard shortcut by its action, such as Go to
  symbol, and opens Keys on its row. Each setting found is a link of its own
  under its page.
- General, Editor, Terminal, Keys and Live templates say they are kept for
  every project, and This project says it is kept for that project alone.
  Layout and Screen reader mode say they are kept on this device, so each
  device has its own, and General and Terminal point to them. With no
  project open, This project has Open a project.
- [Model for new sessions](settings.md) says what Claude's own default is,
  and that sessions already running keep the model they started with.
- Help and logs folds the last lines of the host log under "Last lines of
  the host log", and reads them only once opened.
- Updates says why when it cannot read the version, with Try again, instead of
  loading until the page is closed.

## v1.0.14

The desktop app lives in the tray, with the system's notifications and a count
of the sessions that need you on the taskbar or the dock, and on a Mac it
comes as Flockdeck.app with a menu bar. [`flockdeck
doctor`](troubleshooting.md#check-this-computer) checks the computer Flockdeck
runs on. In a folder of repositories, a helper can work on [one branch in
several of them](sessions.md#roles-and-helpers). Scratch files keep notes
outside the project, and shelves put changes aside. Node.js and TypeScript
programs can be debugged, and a branch goes from review to merged to removed
from its merge card. It is a normal update from v1.0.13.

### Desktop app

- The [desktop app](first-run.md#the-desktop-app) has a tray icon (the menu
  bar on a Mac) that shows the waiting mark and, on a Mac, how many sessions
  need you. Its menu has Open Flockdeck, each waiting session, Pair a device,
  Start at sign-in and Quit Flockdeck. Quit asks first and says what it stops.
- Closing the window leaves the app in the tray and frees the window's memory.
  After sign-in the app starts in the tray with no window, and opening the app
  again shows the window of the one running.
- The app shows the system's notifications when a session waits, or finishes
  its turn if you ask for that, while its window is not in front or is closed.
  Clicking one opens the session. They follow "System notification" and "Also
  when a session finishes its turn" in Settings, Notifications, where Send
  test sends one.
- The taskbar button on Windows and the dock icon on a Mac show how many
  sessions need you.
- A desktop app left open through an update restarts into the new version by
  itself: at once when its window is closed to the tray, or once the window
  has been out of focus for two minutes. Until then the tray menu has Restart
  to update.
- Signing in on macOS and Linux starts the desktop app in the tray too, as on
  Windows. With only the host installed, the host starts by itself.
- On a Mac the app comes as Flockdeck.app, with its icon, so notifications,
  the dock badge and the menu-bar icon work as macOS expects. The install
  script puts it in `~/Applications` and links `~/.local/bin/flockdeck` to the
  host inside it. An update replaces the bundle's contents as one, and if it
  cannot go in, the app stays as it was and the update waits for the next
  restart.
- A copy started through a linked folder, such as a profile on another drive,
  updates as usual.
- An update replaces each program in one step, and on a Mac swaps the inside
  of Flockdeck.app in one step, so the app always has a complete version to
  start.
- On a Mac the app has a menu bar: Settings and Pair a device in the Flockdeck
  menu, the tool windows in View, and the other shortcuts in Go, each with the
  keys Settings gives it. Cmd+W closes the window.
- Pair a device, in the tray menu and the Mac's menu bar, opens Settings at
  Devices.

### Check this computer

- `flockdeck doctor` checks the computer and prints a line for each check,
  marked ok, warn or fail, with what to do under each warn and fail. It covers
  Claude Code's version and sign-in, git, the host and its port, the data
  folder's permissions and free space, start at sign-in, the relay's answer
  time and the clock when remote access is on, a waiting update, and for each
  project its folder, its repositories and the language servers its languages
  need.
- It exits 1 when a check fails, and `--json` prints the same report for
  support. The relay is the only computer it asks over the network, and the
  report holds no token, credential or account email. It shows your home
  folder as `~`.
- Settings, Help and logs has Check this computer, which shows the same report
  on an Owner device.

### Helpers across repositories

- In a folder of repositories, a session can give a helper one branch in
  several of them. The helper works in a worktree set: a folder beside the
  project folder with each repository's worktree at its own path, so paths
  read as they do in the project folder. Its result names each commit and file
  by its repository. A set keeps working if one of its repositories is renamed
  later, and a branch name that clashes with a branch in any of the
  repositories is refused before any worktree is made.
- The Team page has Review for each repository's branch, and the phone has
  Branch and merge for each. On the phone, such a helper's Branch opens its
  first repository's branch with a link to each of the others. Each branch is
  reviewed and merged on its own, and removing the last of the set's worktrees
  removes its folder.
- A helper that finishes is told in the window, and by the browser's or the
  desktop app's notification where that is on, also with the app's window
  closed. A helper with a worktree of its own gets Review on the notice. "When
  a helper finishes", in Settings, Notifications, turns this off.
- Push to devices has a Helper done column, on for every device unless you
  turn it off. Tapping the notification opens the helper that finished, on its
  branch, or the team when several have.
- Each session in the Team page's graph says what it is doing, with the tool
  it is using, and how many files it has edited. A helper with a worktree of
  its own has Review branch next to Open session.
- The phone's Sessions list has Team above the sessions while there are
  helpers: each project's helpers under the session that started them, with
  what each is doing, the files it has edited and what finished helpers
  returned.
- Two worktrees newly predicted to conflict are told as soon as the forecast
  finds it, while the sessions in them can still change course: which
  branches, in which files, with Worktrees to see the merge order.

### Scratch files and shelves

- [Scratch files](editor.md#scratch-files) are notes and snippets that belong
  to a project but live outside its folder and git. Make one in any language
  from Search or the Scratches list at the foot of Files. They open with the
  full editor, with language servers where the language supports loose files,
  and are kept across restarts.
- [Shelve](review.md#shelve) puts checked files, untracked ones included, or
  single hunks of a diff on a named shelf that Flockdeck keeps for the
  repository, outside it. The Shelf list in Changes brings a shelf back with a
  three-way merge that takes in the edits you made since, staged or not, shows
  its diff and deletes it. A shelf that merges cleanly leaves the list; one
  that meets conflicts is kept, and its files show as conflicts to resolve.

### Debugging Node.js and TypeScript

- Node.js and TypeScript programs are [debugged with
  js-debug](editor.md#debugging-nodejs-and-typescript): give the path to its
  `dapDebugServer.js` under Debugging in Settings, or put `js-debug-adapter`
  on the PATH.
- A run configuration whose command is node, npm, npx, pnpm, yarn, tsx or
  ts-node has Debug, with breakpoints, conditions, hit counts, logpoints,
  stepping, threads, variables and watches, and the program's output in its
  terminal. Each Node.js process the program starts is debugged too, and
  breakpoints in TypeScript files follow the source maps.
- The run mark beside a node:test or vitest test has Debug, which debugs that
  test alone.
- Set value, on a variable in the Debug view, sets it in the stopped program:
  press F2 on it or click its pencil, and type the new value. It works in Go
  programs too.
- When a Node.js program stops, the Debug view shows the variables of the
  frame it stopped in, and watches read them there.

### From review to merged

- The [merge dialog](sessions.md#review-a-branch) offers Fast-forward next to
  Merge when the project's branch has not moved since the branch started,
  which takes the branch's commits in as they are, with no merge commit. Its
  History line says which of the two the merge can be.
- Once a branch is merged, its merge card offers Remove worktree..., which
  removes the worktree and its branch after the usual confirmation. Remove
  merged, next to Create worktree on the desktop and the phone, removes every
  merged worktree with no uncommitted work and no session in it, with its
  branch, and names any it could not remove.
- Ask for changes..., on a branch's merge card on the desktop and the phone,
  sends what to change to the session working in that worktree, a helper
  first. Claude gets it at once if it waits at its prompt, or when its turn
  ends.
- Review's tab is named after the worktree's folder, and a session's "What it
  did on its branch" links to it.
- Lockfiles, minified files and other generated files are folded in a branch's
  diff, and no longer push the files after them past what the diff shows. A
  long diff draws only the files in sight.
- In a branch's diff, Ctrl+F7 and Ctrl+Shift+F7 go from change to change and
  Alt+Down and Alt+Up from file to file. Tab stops once per change.
- The same keys work in one file's diff from Changes, where Alt+Down and
  Alt+Up open the next or previous changed file in the same tab.
- Confirm merge, which a session's Merge... opens, has Merge... itself, and
  Ctrl+Enter there opens the merge confirmation. The confirmation can remove
  the worktree and its branch once the merge is done, and each project
  remembers the choice.
- Once a branch is merged from its card, the card offers End session... for
  the sessions still running in that worktree, and Remove worktree..., and
  Merge is no longer its main button.

### Sessions

- Pin session to top, in a session's menu or on the phone's session screen,
  lists it first in Sessions and on the phone, on every device and across
  restarts.
- Next session and Previous session go through every open session in the
  Sessions list's order, from a terminal too: Alt+Shift+J and Alt+Shift+K, or
  Cmd+Option+9 and Cmd+Option+8 on a Mac.
- Queue prompt, in a session's header, its menu and Search, takes the next
  instruction while Claude works. Flockdeck types it in once Claude waits at
  its prompt, with or without a window open, and keeps it across restarts. A
  question or permission prompt is never answered with it. On the phone, Queue
  sits next to Send.
- "What it did on its branch" lists the files the session edited, newest
  first, each with Show diff. The phone's Branch page shows the same list, and
  its Show diff opens Review on that file.
- Search conversations, in Sessions' Earlier list and the phone's Resume,
  finds what you or Claude said in the project's conversations, with a few
  lines around each match. A conversation a session holds opens that session;
  the others offer Resume and Fork.
- Export transcript, in a session's menu, and Export on each earlier
  conversation save the conversation as a Markdown file: what you and Claude
  said, turn by turn, and the tools Claude used.
- A session that was not started again says why, on its row and tab and on the
  phone: Claude Code missing or too old, its folder gone, its project closed,
  or a start that failed. One whose conversation Claude no longer had says it
  started fresh.
- When sessions start again, one waiting at a question, such as Claude's
  question about trusting a folder, no longer holds up the others.
- With many sessions, Sessions filters by state and by name, folds each
  project under its heading and lists helpers under the session that started
  them. End finished... ends every finished session at once.
- Sessions that wait or finish together share one notice that names them, and
  one system notification.
- Team counts its helpers by state, and folds a session's ended helpers into
  one row.
- A session working in a worktree of its own has Review its branch and Merge
  its branch... in its menu, in Sessions and on its tab.
- When a session asks to start a helper, the question says how many more
  helpers wait for an answer, and where to stop being asked: Settings, This
  project.
- Next waiting session and Next session say when no session is waiting or
  open, instead of doing nothing.
- A session from a closed project that can't be reopened from Sessions says to
  open its folder from Projects.
- Needs you answers a session's permission prompt in place, with Allow, Deny
  and a reason, as the phone does. A Watch device still has Open.
- Next waiting, in Sessions, shows how many sessions wait, and says why it is
  dimmed when none does.
- Start a team instead keeps the first message you typed for the new session
  as the team's task.
- A screen reader reads Start session's reason for being unavailable with the
  button.

### Running and testing

- A [run configuration](editor.md#run-configurations) can name an env file in
  the checkout and set its own environment variables, one `NAME=value` a line.
  The env file is read each time the configuration runs, tests or debugs.
  Watch devices see neither the values nor the commands.
- Run configurations offers Makefile targets and Go programs to add, as it
  does package.json scripts. In a folder of repositories, each repository's
  Makefile is offered.
- History, in the Tests view, lists the latest 20 test runs with how long each
  took, the tests that newly failed and those fixed since the run before, and
  the slowest tests.
- Rerun on save, in the Tests view, runs the latest tests again each time a
  file of the project is saved.
- Completion fetches an item's documentation when you choose it, from language
  servers that send it on request.

### Starting at sign-in

- On Windows, turning Flockdeck off in Task Manager's Startup apps turns
  "Start Flockdeck when you sign in" off too, and turning the setting on in
  Flockdeck turns it back on there.
- Reinstalling on Windows keeps Flockdeck starting at sign-in, unless you had
  turned that off.
- On a Mac, a LaunchAgent you installed yourself, such as for a Mac with no
  screen, is left as you wrote it. The setting shows as on, and turning it off
  says how to remove it.

### Projects with several repositories

- A folder of 30 repositories opens in 0.2 s, and search, status and the
  conflict forecast do far less work. Each repository's local history keeps
  its own pace, so ten minutes in such a folder take a quarter of the work
  they did.
- Language servers hear of changed files from Flockdeck's file watcher.
  Looking through a large checkout for changes takes 85 ms instead of 2.5 s.
- Repositories are named as they are on disk, branch labels follow a branch
  switch, and a folder with no repository is looked through less often.
- A file's tab shows a conflict from its own repository's status.
- Opening a folder of many repositories keeps the computer responsive:
  Flockdeck runs only as many git commands at once as the processor has cores,
  and what's on screen goes first.

### Editor and terminal

- Search ranks files by the letters in their names and the starts of their
  words, and puts the files you opened last first.
- Find in files says how many matches it found in how many files, and keeps
  Match case, Whole word and Regex as you left them. In the Replace in files
  preview, a match's line number opens the file there.
- A long tab strip scrolls with the mouse wheel and lists every tab behind a
  button at its end. A tab can move to the group beside it, and Ctrl+\ splits
  the tab on screen to the right.
- In a terminal, Ctrl+Shift+C and Ctrl+Shift+V copy and paste, and Ctrl with
  the mouse wheel zooms the text. A terminal's colours match the editor's and
  follow the accent colour.
- Resolving a conflicting file opens the next one in its place, and says when
  none are left.
- A merge, rebase or cherry-pick that stopped says how many files still
  conflict, and Resolve next conflict opens the first. Continue waits until
  none is left, and says why.
- The commit message box names the key that commits, and Amend last commit
  says why it is off.
- Compare branches has Swap, which turns the two branches round.
- In one file's diff, Shift and a click on a line's sign picks every line from
  the last one picked. Down and Up go between the lines that can be picked,
  Space picks one, and Shift+Space picks the range.
- After staging, unstaging or reverting a hunk, Flockdeck says what it did and
  how many hunks are left.
- In Compare branches, the second branch's picker takes the focus once the
  first is picked.
- When Continue applies the last commit of a rebase or cherry-pick, the notice
  offers Edit its message, which opens that commit's message with Amend.
- Recent messages has a filter, and Enter in it takes the first message left.

### Settings and keys

- Settings has a This project page with the model for new sessions, Ask before
  a session starts a helper, Format on save and Rerun on save. Rerun on save
  is kept for each project.
- The editor's occurrence keys are Alt+G, Alt+Shift+G and Ctrl+Alt+Shift+G, so
  Alt+J and Alt+Shift+J reach the next waiting session and the next session
  from a file too.
- After an update, a notice offers What's new, the release's notes, once on
  each device. Help and logs and the phone's More have What's new to read them
  again.

### Getting started

- When Claude Code is not installed or not signed in, the first screen, New
  session and the phone's Start say so, with Install Claude Code or Sign in,
  and Check again. Done after signing in checks that it worked.
- An API key counts as signed in: one in the machine's environment, an
  apiKeyHelper in Claude's settings, or a key saved in Settings for a project,
  for that project. Sessions start without asking you to sign in, and
  `flockdeck doctor` says an API key is set. With keys saved only for some
  projects, it names the projects where sessions start.
- The first screen says what a project is, and Choose folder... is its one
  primary button. Until a project is open, the tool window buttons that need
  one say so.
- A new project's empty editor says what a session gets in that folder: its
  own worktree, a branch of one of several repositories, or the shared folder
  when it is not a repository.
- New session needs only Start: its options are folded under Options, and each
  permission mode says what it does. The phone with no project goes straight
  to opening one.
- Team explains helpers before the first one, and pairing says what a paired
  device can do.
- An empty Sessions list says what a session is and how to start one.
- The window and the phone open faster.

### Keyboard and screen readers

- Each tab strip and the tool window bar is one Tab stop, with the arrow keys
  moving along it. Editor groups are named regions, and each view under a
  strip is its tab's panel.
- A floating pane's menu has Move and Resize, so the arrow keys move or size
  it. Shift takes bigger steps, Enter keeps the change and Esc puts it back.
- Screen readers hear notices, the number of sessions waiting, when tests
  start and end, when a shell or run ends, and confirmations such as
  "Copied.". Tabs and file rows read "unsaved" and "conflict".
- Menu buttons say whether their menu is open, and buttons in Sessions name
  the conversation they act on.
- Text colours reach WCAG AA contrast on every surface, and the editor's caret
  stops blinking when the system asks for less motion.
- On the phone, a new screen moves the focus to its title and Back returns it,
  cards are read as they arrive, and every control is at least 44 px.
- A view that is still loading shows the same "Loading..." line after a
  moment, and screen readers hear it as a status.
- On a touch screen, the links under a code hint are 44 px tall, as other
  links are.

### Settings

- Screen reader mode for terminals is each device's own, so a Watch device can
  turn it on too.
- On a Watch device, each page of the host's settings says that only an Owner
  device can change them. Notifications says it is kept on this device.
- General runs from what most people change to what few do, and rows that had
  one value are gone. Switches whose effect is not obvious say what they do.
- Pair a device is in Devices only. Remote and account links to it, and the
  relay moves to the end of that page.
- Search finds the words each page shows.

### Phone

- With one session's cards answered, Next opens the session that has waited
  longest for an answer.
- What you type to Claude, and a new session's first message, are kept until
  sent, even if the browser reloads the page in the background.
- A page you come back to checks its connection, and one lost while the phone
  slept connects again at once.
- The back gesture closes the open screen instead of leaving the page.
- On the home screen, the icon shows how many sessions are waiting, fills its
  square on iPhone and takes the launcher's shape on Android.
- On its side, the phone gives more of the screen to what you are reading.
- On the remote page, the back gesture returns from a desktop to the list.
- When the relay restarts, the phone connects again within seconds.
- A phone that a desktop turns away says the desktop isn't available right now
  and keeps trying. After two minutes it tries every 30 seconds, and offers to
  forget it too. A desktop that signs in again later gets its phones back by
  itself.
- When the connection drops, the phone keeps the screen it was on, with a band
  above it that says the computer can't be reached and offers Retry. It says
  when the connection is back.
- "Claude is asking. Show the card" sits above the keys, where your thumb is,
  instead of at the top of the terminal.
- Send and Queue say why they are off: nothing typed, or no connection.
- The check boxes in Review are a finger's size from the start.
- Team and What's new have their Back button at the bottom, within reach of
  your thumb.
- A tap on a session row just after the list regroups is ignored, so it can't
  open a session that moved under your finger.
- A first connection that takes more than 10 seconds says what to check and
  offers Retry.
- Review answers sooner over a remote connection: it reads a file's diff again
  only when the file changed.
- The status line says "this network" when the phone reaches the computer over
  your local network.
- With a session's cards answered, Next and Back to sessions come first.

### Command line

- `flockdeck -h` groups the commands, and every command answers `-h` with its
  flags and exit codes. `flockdeck remote -h` groups its commands into remote
  access, devices and account.
- A mistake in a command says what was wrong and where its help is, and exits
  2. Errors say what went wrong, then what to do.
- The remote commands use the app's words: Owner and Watch, desktop, revoke a
  device, remove a desktop and delete the account.

### Names, devices and pairing

- Search lists every tool window that has a key, Go to symbol and Interrupt.
  Settings in Search use the words their pages show.
- Roles read Owner and Watch throughout: Make Owner and Make Watch, in
  Settings, Devices, change a device's role.
- A phone or browser removed from a desktop can pair with it again by an
  emailed link.
- When a desktop has as many devices as it can hold, pairing by email says so,
  and says to remove one in Settings, Devices, then ask for a new link.
- A pairing link or QR code shown before the relay restarts still works after
  it.
- A desktop the relay stops accepting signs in to the relay again by itself,
  and its phones and browsers reconnect without pairing again. When the relay
  needs you to confirm your email, the desktop says Sign in again, and its
  button takes you to that step.
- A Watch device no longer sees the session menu's Owner items, the Tests
  view's Rerun, Stop and History, Queue, Send, a helper notice's Review or run
  configuration offers.
- F7, F8, F9 and Shift+F8 leave a focused terminal alone, and the keyboard
  shortcuts list shows them and F6.
- One wording throughout: labels say folder, and Working tree vs is
  Uncommitted changes vs. A control ends in ... only when a confirmation or
  more input follows. Delete is for what Flockdeck stores, such as templates,
  bookmarks, roles and run configurations, and Remove is for worktrees,
  desktops and API keys. Host messages read as sentences, and the phone says
  the desktop.
- A file's tab, the editor, the file tree and a row of Changes offer the same
  file items.
- Flockdeck doesn't run git in a folder whose .git file points to a network
  location, and says so.
- Skip commit, during a rebase, cherry-pick or revert, asks with a red button,
  as other confirmations that drop changes do.

## v1.0.13

This release fixes sessions coming back after a restart, starting at sign-in
and pairing by email in v1.0.12. Update from v1.0.12 as usual.

### Sessions

- [Sessions come back](sessions.md#follow-your-sessions) once Claude Code can
  run again. If Claude Code is missing, being updated or slow to start when
  Flockdeck starts, the sessions wait for the next start, so after you install
  or update it and start Flockdeck again, they all return.
- A session that stops while Flockdeck is starting it, because you quit, sign
  out or update, comes back the next time.
- A helper that had not taken its first prompt yet, such as one still at
  Claude's question about trusting a folder, gets that prompt when it starts
  again. The session that started it hears back as it should.

### Starting at sign-in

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

### Pairing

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
  running](first-run.md#flockdeck-is-already-running), and when [the port is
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
