# Phone

Scan the pairing code shown in Flockdeck on your machine, under Settings >
Devices > Pair a device, or open the pairing link on the phone, and
follow [pairing and roles](pairing.md). The remote page opened with no machine
paired says the same.
On a phone, either way up, and on a touch screen under 700 pixels wide,
Flockdeck has its own layout, with tabs for Sessions, Start, Review, Files and More. Sessions shows
how many sessions are waiting for an answer, whichever tab is open. Notices
appear just above the tabs, and More lists the recent ones, where one about a
session opens it. More has What's new, the release notes of the version the
machine runs, with its Back button at the bottom, and Open the desktop layout;
Phone layout, in its status bar, comes back. More has the settings a phone
uses, notifications and providers. Its All settings row says what the desktop
layout's Settings has (appearance, editor, terminal, keys, the project's
other settings, Claude and the account) and opens it there. On a Watch device, More says
"Only an Owner device can do this: pair devices, change providers, update
Flockdeck." The line at the very top says "encrypted" through the
relay, "this machine" for a page opened on the machine itself, "this
network" when the phone reaches the machine over your local network, and
"offline" while the connection is down. A first connection that takes more
than 10 seconds says to check that Flockdeck is running on the machine and
that it is online, with "Try again" to try straight away. Sessions lists what needs you and opens
each session's terminal, with pinned sessions first in each group. A merge or
rebase stopped on conflicts heads the list, such as "Merge in progress on
main" with "1 file in conflict: resolve or abort in Review.", or "No
conflicts are left: finish it in Review."; tap it to go to Review. With five
or more sessions, Find a session narrows the list by name, folder, state and
project. A session whose worktree git predicts will conflict with another's, or
with the project folder's branch, says so under its name. Branch, beside a
session, shows what it did on its branch, as described in [git and
review](review.md#what-a-session-did-on-its-branch), and Review there opens that
worktree's review. For a session in a worktree of its own, the Branch screen
also has the branch's merge card, with Merge and Ask for changes, and a file
in its summary opens that file in Review's diff of the branch. Show diff,
beside a file it edited, opens Review with that file's diff. A session's
screen has Rename..., Pin to top and End session.... Back at the top, or the
phone's back gesture or button, closes the screen that is open. On the
remote page it also returns from a desktop, or a pairing, to the list of
desktops.

Under Needs you, each session says how long it has waited, such as "5 min
ago". Until this phone gets notifications from the machine, the list offers
them under "Know when Claude needs you", with Turn on notifications and Not
now. Not now puts the offer away on this phone; you can still turn
notifications on in More, under Settings. In Safari on an iPhone or iPad, the
offer says "On iPhone and iPad, push works from the Home Screen. In Safari,
tap Share, then Add to Home Screen, and open Flockdeck from there. If it
lists no desktop there, pair this device again from there."

A session that is asking opens on its cards. Once you have answered them,
Next opens the session that has waited longest for an answer, so several
sessions are answered one after another.

Before any session has helpers, Team is the last row of the list, "Start a
team: a manager session splits the work among helpers". Its screen has Start
a team, which opens Start with the manager role chosen and New worktree off;
with no role that can start helpers, it says "No role can start helpers.
Roles are made in Team on the desk." A Watch device sees Team only once
there is a team. Choosing a role that can start helpers under Start's
Options says the same: "This starts a team: the session can start helpers on
branches of their own, each with your approval. It works in the project
folder."

While sessions have helpers, Team sits above the list, with how many helpers
there are and how many have finished. Its Back button is at the bottom, within
reach of your thumb. It lists each project's sessions that
started helpers, with their helpers under them, each with what it is doing
and how many files it has edited. A helper more than two levels down is
indented no further, on the phone and in the machine's Sessions list, and says which session started it, as "started by
api". Each helper waiting for an answer is listed
with Start helper and Refuse, and with two or more, Start all and Refuse all.
Tap one for Open session, Branch and merge,
which opens its Branch screen, and the answers its helpers returned. A
running session also has the message box Team has on the machine, and End
*name*, which asks first; a Watch device has neither. A
helper in a worktree set has Branch and merge for each repository, such as
Branch and merge api, each with that repository's merge card. A screen
reader hears whose it is, as "Branch and merge api of *helper*". Such a
helper's Branch in the session list opens its first repository's branch,
with Branch of web and so on for the others; Review there opens the
repository shown.

Review lists the changed files by name, adding the folder when two share
a name. On Review, tap a line's number in a diff to leave a comment
for the session, as described in [git and
review](review.md#comments-for-a-session). Review also has Commit, Undo last commit..., Push..., Pull
and Branches..., where you switch branches and push or delete tags. Once a pull
has asked whether to merge or rebase, Review says which it does, with Ask again.
A device with the Watch role cannot answer or type.

Under Worktrees, Review lists each worktree with its state, how many commits
its branch is behind the project folder's branch, and whether it merges cleanly
now. At 20 or more commits behind it is marked stale. Above the list, Review
names the branches that can land first without breaking another. Rebase onto
the project's branch replays the worktree's commits on top of it. With a session running in
the worktree, it asks a second time, since the files change under the session.
Remove... deletes the worktree's folder and says which ignored files, which git
does not keep, go with it. For a merged branch it offers Remove with branch, or
Remove, keep branch. A worktree Flockdeck made that still holds work, commits
not merged or changes not committed, has Discard work... in place of
Remove..., which deletes the folder and the branch with that work, as
described in [discard a branch's work](review.md#discard-a-branchs-work).
These are the same confirmations as on the machine, and need an Owner
device. Below the list, name a new branch and press Create
worktree to make one, "Prune *N* stale..." drops git's record of worktrees
whose folders are gone, and "Remove *N* merged..." removes every merged
worktree nothing keeps, with its branch.

Each worktree with commits to merge has a merge card on Review, and the top
of Review says how many, such as "2 branches to merge": tap it to go to the
merge cards. Show the diff,
under it, opens the branch's diff as the machine has it: mark files viewed,
comment on lines, and undo a change, as described in
[reviewing an agent's branch](review.md#review-an-agents-branch). A file too
large to show there has Open it in Compare, and Back to the diff returns to it.
Hide whitespace changes, above the diff, works as on the machine.
Under an open diff, Previous change, Next change, Previous file and Next file
move through the branch's changes and say where they landed, as the
machine's keys do. In a folder of repositories, where Review groups the
changes by repository, they go through each repository's own files.
The merge card has the same Merge as on the machine, with Fast-forward when the project's
branch has not moved, Ask for changes for the session in the worktree, and
Remove worktree once the branch is merged. As on the machine, a branch that
would conflict has "Ask *session* to resolve them", a worktree set has Merge
all..., and a worktree Flockdeck made that still holds work has Discard
work.... When a helper finishes, Review on
its notice opens Review for the helper's folder.

A conflicted file in Review says both sides changed it, and has Resolve
conflict, which shows each block of the conflict with Keep for each side,
named by its branch or commit, and Keep both, then Apply, as
described in [when git stops for
conflicts](review.md#when-git-stops-for-conflicts). Back to Review returns.
A merge from a session's branch screen that stops on conflicts opens the
first conflicting file over the branch, with Back to the branch. The
branch's card lists the files still in conflict, with Abort merge..., and
Commit merge once none are left, as on the machine.
While a merge, cherry-pick, revert or rebase is under way, Review shows it
as Changes does on the machine: where it stopped, Abort, and for a rebase,
cherry-pick or revert, Continue and Skip commit. A merge whose conflicts you resolved to your side lists no file and
is still committed: write the message and press Commit. "Compare branches...",
under the branch name, lists the commits each of two branches has that the
other does not, and Back to Review returns.

Start session stays at the bottom of the screen while the form scrolls, so it
is in reach with the keyboard up. A new session's first message, on Start, is kept on the phone until the
session starts, as is what you type to Claude under a terminal until it is
sent. Both are still there if the browser reloads the page while you are in
another app. So are a card's own answer, its reason for denying, and the own
words for each of several questions, until the request is answered here or
elsewhere.

Once a provider besides Anthropic is set up, Start's Options have Provider
and Model, as New session does on the machine (see [choose a
provider](sessions.md#choose-a-provider)), and say what a local provider's
server is doing. A session on another provider has its name beside
it in Sessions, Team and the session's header. More lists the
[providers](settings.md#providers); on an Owner device, tap one for Test,
Download model, Edit and Remove..., or add one under Add.

On an Owner device, More also has a section under the project's name with
"Provider for new sessions" and "Model for new sessions", as in Settings, This
project on the machine, and a row for each [role](sessions.md#roles-and-helpers)
that opens the role's Provider and Model. A role left on "The project's"
provider uses the project's. On a Watch device the section says what new
sessions run on, such as "New sessions run on Anthropic, Claude's own default
model.", and "Only an Owner device can do this: change what it runs on."

A session that ran out of Claude usage offers to continue on another
provider, and Wait,
and Start warns while the limit is reached, as on the machine (see [when
Claude runs out](sessions.md#when-claude-runs-out)). With no provider set
up, Add a provider opens More. Once Claude can be used again, Sessions
offers to move the sessions back to Anthropic, and after credit runs out it
offers "I've added credit" first.

Earlier, on Start, lists the project's earlier conversations to resume or
fork. Read opens one over the list, a page at a time, with Resume, Fork and
Export, and Back to Earlier. Search conversations finds words in what you or
Claude said in them, and Export saves one as a Markdown file.

With no project open on the machine, Start has a field for a folder: type
its full path and press Open, or press Choose folder... to pick it from the
machine's folders, starting at your home folder. Until then, Review and Files point you there. A
Watch device can't open one, and its Start says how to become an owner.

The search at the top of Files finds file names and text. File names are
found on the machine as you type, so every file in the project is reached. The File mask field
under it keeps the search to some files, with the same globs as the
machine's [search](editor.md#replace-in-files), such as `*.go, !vendor/`.
It says where it searches, and lists each file once with its match count and
its matches under it by line. Past 500 results it says "More than 500
results. Narrow the search."

A file opened from Files has three buttons at the top. Local history lists the
versions Flockdeck kept of it, as [local history](editor.md#local-history) does
on the machine. Git history lists the commits that changed it, with the same
branch picker as the [git log](review.md#git-log). Compare with branch... shows
the file as a branch you pick has it against the working copy, in one column:
the working copy's lines, with the branch's lines struck through where they
differ. What they open, such as a commit or a diff, opens on top, and Back
returns to the one before. A Watch device can read all three but cannot
restore a version.

When Flockdeck runs on Windows with Claude Code 2.1.336 or later, you can answer
Claude's permission requests and questions from the phone. When Claude asks
with no card to answer, a screen reader hears, for example, "Claude is asking
to use Bash. Answer below." Answer within 10
minutes. After that the card says "Timed out", and you answer in the session's
terminal. A card with one question, where one choice is the answer, has "Or
your own answer" under its choices, with Send answer: what you type goes to
Claude as typed, as Other does in the terminal. A question with no choices
has "Your answer" instead. A card with several questions, or a question that
takes several choices, is one form: each question with its choices, "Pick
any." beside one that takes several, and "Or your own answer" under each
that takes one. Send answers stays off until every question has an answer.
A machine running a version before v1.0.23 says "Update Flockdeck on *machine* to answer
several questions from here." The cards sit at the bottom of the screen,
above Show the terminal, in reach of the thumb; more than a screen of them
scrolls. A Watch device sees the cards but cannot answer
them.

## The terminal

Under a session's terminal is a field to type to Claude and a row of keys:
Esc, Tab, Shift Tab, the arrows, Enter, New line, Backspace and Ctrl+C. Enter
sends the prompt. New line starts a new line in it, as Ctrl+J does on a
keyboard. Ctrl applies to the next letter typed in the field, so Ctrl then R
sends Ctrl+R. While Claude is starting, working or asking, Queue, next to
Send, keeps what you typed and Flockdeck sends it once Claude waits at its
prompt, not while it works, as the line beside it says. It shows under the
field, with Clear, until then. One prompt is
queued at a time: with one queued, the button reads Replace queued. After you send, the terminal scrolls to the
newest output. When
you have scrolled back, Latest takes you there.

Tap a web address in the terminal to open it in a new tab. Tap a file path,
such as src/app.ts:12, to open the file on Files at that line.

Below the terminal:

- Find searches the terminal's output, shows "2 of 5" for the match you are
  on, and steps between matches. Past 1,000 matches it says to narrow the
  search, and with none it says how many lines it looked through. Escape in
  its field closes it.
- Select makes a drag select text instead of scrolling. Copy then copies it.
- Text size steps through the sizes, says the one it chose, such as "Text
  size 16 px.", and the phone keeps your choice.
- Attach photo sends a picture to Claude, and says Uploading... until it is
  in Claude's input.
- Interrupt sends Esc to Claude, which stops its turn, as the session header's
  Interrupt does on the machine. It is dimmed while Claude is not working.
- Rename and End session act on the session, as they do on the machine.

While you type, the tab bar and these tools make room for the screen
keyboard, and the field stays in sight above it.

A Watch device can scroll, find and copy, but has no field, keys or session
buttons.

On the phone, opening a terminal shows its last 64 KiB, after a dim
"[Earlier output not loaded]" line when it had printed more; the machine's
own windows show all of it. When a build prints faster than the connection
carries and the phone falls more than 128 KiB behind, the terminal shows
"[Skipped ahead to the latest output]" and goes on from the latest output,
so it stays a second or two behind instead of falling further back.

The phone reads git's status only while Review is open, so sessions writing
files cost it nothing on the session list.

Over Flockdeck Remote, a terminal the phone is not showing, such as a busy
session's while you look at the list, takes no output. When you open it
again, its latest output comes after "[Skipped ahead to the latest output]".

## Home screen

Add Flockdeck to the home screen from the browser's share or menu button. It
then opens in a window of its own, under the status bar, and while it is open
its icon shows how many sessions are waiting for you. On an
iPhone, the home screen also keeps the pairing keys, which Safari otherwise
deletes after 7 days without a visit, and is where notifications work.

When you come back to the page after a while, it checks that the machine
still answers. If the connection was lost while the phone slept, it
connects again at once and shows what changed. When the connection drops,
the phone keeps the screen it was on, and the line at the top says
"offline". A drop that lasts more than 4 seconds also shows a band above it
that says the
machine cannot be reached, when the page last heard from it, and "Try again"
to try straight away. It says when the connection is back, and a screen
reader hears "Connected to *machine* again." On the machine's own window, a
screen reader hears the same once the lost-connection dialog goes. Send and Queue say
why they are off: nothing typed, or no connection.

The phone layout works either way up. On its side, the top line moves into
the header and the tab bar takes less height.

## One terminal in two windows

A terminal has one size, and the window that last typed into it sets it. When
you type on the phone, the terminal takes the phone's width. When you go back to
the machine and type there, it takes the machine's again.

A window that has not typed shows the terminal at its current size. If it is
too wide, the window uses smaller text, down to 10 px, then scrolls sideways.
It says "Sized by another window" until you type there, with Fit to this
window, which sizes the terminal to this window without typing into it, so a
long answer can be read there. The desktop layout has it too. A Watch device never
sets the size.

## Notifications

Settings, Notifications, has "Push to this device", which sends a notification
to the phone when a session waits for you, finishes its turn, a helper
finishes, or a session stops with an error, even while the page is closed.
It is off by default. Without remote access through a relay that supports
it, the section says "Push needs remote access, through a relay that supports
it." Choose which of the four each device gets, and send a test to check it works. The sessions list offers to turn it on too, under "Know when Claude needs
you".
Helper done is on unless you turn it off, also for a device that had push on
before, and a helper finishing is also sent to a device with Finished on. On an iPhone, add Flockdeck to the
home screen first: Safari sends notifications only to a web app opened from
there.

Each paired machine sends its own notifications, so a phone paired with
several can have push on for some and off for others. Tapping a notification
opens the machine that sent it, on the one session waiting there. A session
that ran out of Claude usage counts as waiting, so tapping its notification
opens it where it asks whether to continue on another provider or wait. A
notification that a device was added by email goes to every Owner device with
push on, whatever its switches say, and tapping it opens the device list,
where the new device has Remove. With none
waiting, it opens the Branch screen of the helper that finished in the last
15 minutes, or Team when several did. Its notifications go once you open that
machine and nothing there is waiting for you. Forgetting a machine on the
phone stops its notifications.

A machine sends a device at most one notification of each kind a minute. One
that comes sooner is sent when the minute is up, and a "waiting" one only if a
session still waits by then. No notification of any kind is sent about a
session that is open and in view in an Owner window or on the machine
itself, since you are watching it there. While an Owner window has the
focus, a push waits 30 seconds, and is not sent if the session was answered
or came on screen meanwhile.

## Accessibility

VoiceOver and TalkBack read a notice that a session needs you as it appears.
In the team, each helper is read with "started by *name*", at every level.
Lines grow with the phone's text size, and on a phone held sideways the
title keeps room beside the status words. Under a high-contrast setting, the
chosen project filter, tab, Ctrl key and selected rows show in the system's
highlight colour, and the waiting, finished and failed dots keep their
colours, ringed in the system's text colour.
