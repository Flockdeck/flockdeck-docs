# Sessions and worktrees

A session is one Claude Code process, with its terminal in a tab. Flockdeck
runs as many as you start, each in its own git worktree and branch unless you
choose otherwise, so they don't edit each other's files. This page covers
starting and following sessions, the helpers a session can start, and the
Worktrees page where you review, merge and remove their branches.

## Start a session

"+ New session", at the top right, opens the form.

- Folder. "New worktree" is selected first: the session gets a new branch, in
  a folder of its own next to the project named `<project>-<branch>`. Branch
  starts as `session-1`, or the next number no branch has yet; type over it
  to use another name. The phone's Start does the same. The other choice, the project's name with
  "(shared)", runs the session in the project folder itself. Until something
  is committed, there is no worktree to offer, and the form says "Nothing is
  committed yet, so the session works in the project folder: a new worktree
  starts from a commit and would have none of the files. Commit them first, in
  Changes, to give sessions worktrees of their own." The phone's Start says
  "in Review".
- Also work in. In a folder of repositories, a box for each other
  repository. Each one ticked gets the same branch in its own worktree, in a
  worktree set, and each repository's branch is reviewed and merged on its
  own. A worktree in a set is named by the set's folder and its repository,
  such as `orchard-login/api`, in Worktrees, in Review on the phone and when
  it is removed. The phone's Start has Also work in too.
- Name, shown on the session's tab and in the lists. Left empty, the session
  takes the start of its first message, or else its branch.
- Role, which says "A role gives the session a briefing to start from, and
  says whether it may start helpers." Choosing a role that can start helpers
  says that it starts a team and moves the session to the project folder, as
  Start a team does. See [roles and helpers](#roles-and-helpers).
- "Start a team instead", with "A team splits up a task: its lead session
  starts helpers, each on a branch of its own, with your approval."
- Provider, under Options, once a provider besides Anthropic is set up. See
  [choose a provider](#choose-a-provider).
- Model, Permission mode and Effort. "Claude's own default" and "Your
  setting" leave them to your Claude Code settings. Permission mode starts on
  "Your setting (recommended)": "Starts as your Claude Code settings say.
  With nothing set there, Claude asks you before edits and commands they do
  not already allow." More modes lists the others, named in words with their
  Claude Code names after: "Ask first (default)", "Accept edits
  (acceptEdits)", "Plan first (plan)", "Automatic check (auto)" and "Don't
  ask (dontAsk)", each with a line on what Claude Code does. Effort is "How much
  Claude thinks before it acts. Higher is slower and uses more of your
  usage." The phone's Start says the same of Role and Effort. On another provider,
  type the model's id, or leave it empty for the model the provider is set
  to.
- First message, sent to Claude as the session starts, with any images you
  attach. Start session waits, with "Waiting for the image to upload", until
  each image has uploaded. What you type is kept on the device for each
  project and checkout until it is sent, so a restart or a reloaded window
  does not lose it. Ask for changes keeps its text the same way.

The form shows the exact `claude` command it will run. Start session, or
Ctrl+Enter (Cmd+Enter on a Mac), starts it. Start session stays grey, and says
why, while the branch name is empty, taken or not one git allows.

When starting a session would leave less than 1.5 GB of memory free,
Flockdeck asks first, under "Memory is low". It says how much memory is free
and about how much a Claude Code session uses, measured from the sessions
running, with Start anyway and Cancel. Resume and Fork in Earlier ask the
same, on the machine and the phone, and so does moving a session that ran
out of Claude usage to another provider. A helper a session starts is not asked
about. "Ask before starting a session when memory is low", in Settings,
General, turns the question off.

## Follow your sessions

Alt+2 (Cmd+Option+2 on a Mac) opens Sessions. Each row shows the session's
state:

| State | Meaning |
| --- | --- |
| starting | Claude Code is starting. |
| working | Claude is running. |
| waiting | Claude needs your answer, to a permission request or a question. The row says what for. A question Claude asks before the session starts, such as whether to trust the folder, shows as "waiting: a startup prompt in its pane". |
| may be stuck | Claude has written nothing, sent no events and used no CPU for 7 minutes. See [a session that may be stuck](#a-session-that-may-be-stuck). |
| idle | Claude waits at its prompt: it has just started or was interrupted, or it ended its turn while work it started in the background still runs. |
| finished | Claude ended its turn. |
| out of Claude usage | Claude's usage limit is reached or its credit has run out, with the time it resets when Flockdeck knows it. See [when Claude runs out](#when-claude-runs-out). |
| unknown since *time* | Flockdeck restarted, and the session has not yet said what it is doing. |
| exited | The process has stopped. |
| starting again | Flockdeck is starting the session again after a restart, resuming its conversation. |

Sessions lists them by project, with a helper a step in under the session
that started it. A project's heading says how many sessions it has and how
many wait or may be stuck, such as "1 waiting, 1 may be stuck, 3"; click it to fold them, and the window keeps it folded. Fold all
and Unfold all fold every group at once. With five or more sessions, All,
Waiting, Working and Finished show those in each state, with their counts,
and May be stuck, between Waiting and Working, while any session may be,
and the field below filters by name, folder, state or project name.
Finished lists sessions whose turn ended and those that exited. A session's
tab says "waiting" or "may be stuck" after its name, marked to catch your eye,
or "exited", quietly.

Group by, beside them, lists the sessions by Project or by State: Waiting
first, with the session that has waited longest at the top, then May be
stuck, Working, Idle and Finished. Grouped by state, each row names its project, Alt+Shift+J
goes through the sessions in that order, and the window keeps the choice. A
waiting session's row says how long it has waited, such as "waiting:
question, 4 min ago". End
finished... ends every finished session the list shows, those whose Claude
has exited included, after one confirmation that names them and says how
many only leave the list; each conversation can be resumed from Earlier. A
session whose Claude has exited has "Remove from list..." in its menu, on its
tab and on the phone, which asks 'Remove "*name*" from the list?' and says
its conversation can be resumed from Earlier.

On the machine, the Sessions list can act on several sessions at once.
Ctrl+click (Cmd+click on a Mac) or Space picks a session without opening it.
Shift+click or Shift+Up and Shift+Down pick a run from the last one picked,
and Ctrl+Shift+click adds a run. A plain click opens a session and lets the
picks go, and so does Esc. A picked session that the Show filter, a search
or a folded group hides is dropped from the picks, and showing it again does
not pick it, so the actions apply only to sessions in view. A screen reader
hears "selected" with a picked session's name. A bar over the list says "*N* sessions selected",
with End..., Remove from list..., Move to a provider with Move..., and Clear
selection. Each asks once, as "End *N* sessions?", "Remove *N* sessions from
the list?" or "Move *N* sessions to *provider*?", names the sessions, and
says which are left out and why, such as "Left out: Gone has exited: remove
it from the list instead." End leaves out sessions whose Claude has exited,
Remove leaves out sessions that still run, and
Move leaves out exited sessions, those already on that provider, and those
in a turn, which can move once their turn ends, as "Left out: Lead is in a
turn: it can move once its turn ends." A moved session starts again there
and resumes its conversation.

The status bar counts the sessions waiting, and the Sessions button, Next
waiting, the tab's title and the desktop app's badge show the same number,
including a session of a closed project. In a browser, the tab's title starts
with it, such as "(2) Flockdeck". Alt+J and Alt+K (Cmd+Option+]
and Cmd+Option+[ on a Mac) go to the next and previous one that needs you.
Alt+Shift+J and Alt+Shift+K (Cmd+Option+9 and Cmd+Option+8 on a Mac) go to
the next and previous session in the order Sessions lists them, pinned ones
first, from a terminal too. Both are in Search and can be changed in Settings.
Next waiting, at the top of Sessions, shows how many sessions wait.

Needs you, in Search, lists each session waiting for you, with its project
and folder, and Open. A
session's permission prompt is answered there, with Allow, Deny and a reason,
as on the phone. A Watch device has Open only.
Under Notifications in Settings you can have the browser tell you when a
session waits or finishes. The desktop app does this with the system's
notifications, also with its window closed, and its tray icon lists the
sessions that need you (see [The desktop app](first-run.md#the-desktop-app)).
A notice says what a waiting session needs, as its row does, such as
"Fixes asked a question", "Fixes wants a plan approved" or "Fixes wants to
use Bash". Sessions that wait or finish within a few seconds of each other
share one notice, such as "3 sessions have finished: api, web and docs",
which opens the first of them, and one system notification, which sounds
once. The desktop app's notice, badge and tray also count a session that ran
out of Claude usage, under the same switch as a waiting session.

Attach image..., in a session's header, says Uploading... until the picture
is in Claude's input, then "*file* attached: its path is in Claude's prompt"
for a screen reader. Interrupt, in a session's header, sends Esc to Claude, which stops its
turn. While Claude is not working, Interrupt is dimmed and says so.

Queue prompt, in a session's header, its menu and Search, takes your next
instruction while Claude works. Its form opens with the focus in the field,
and Escape closes it as Cancel does. Flockdeck types it into the session once Claude
waits at its prompt, with or without a window open. Until then it shows under
the header, with Clear. A permission request or a question is never answered
with it, and a queued prompt is kept if Flockdeck restarts. It is dropped if the
session starts another conversation, as after /clear. On the phone, Queue next
to Send does the same.

A row's menu has Rename..., Pin session to top, Restart (Resume once Claude
has exited), Session info, "What it did on its branch", Review its branch and
Merge its branch... for a session in a worktree of its own, or Review its
changes for one in the project folder, Queue prompt...,
Interrupt, Attach image..., Export transcript, Find in terminal, "Show the
conflict forecast" when git predicts a conflict, and End session.... Search
(Ctrl+P) lists the same items for the session on screen. A pinned session is
listed first in its project, here and on the phone, until you unpin it. Export transcript saves
the conversation as a Markdown file: what you and Claude said, turn by turn,
and the tools Claude used.

"What it did on its branch" shows the branch's newest commits, each file it
changed with the lines added and removed, and how the checks went on its head,
with the branch diff and the merge a step away. Below them it lists the files
the session edited, newest first, each with Show diff. The session's header
links to this list once the session has edited more than one file.

Earlier, at the top of Sessions, lists this project's earlier Claude Code
conversations, including ones you had outside Flockdeck. Resume carries one
on as a session; Fork starts a new session from it and leaves the conversation
as it was. Read opens one in a tab without resuming it: what you and Claude
said, under a heading for each turn, with the tools Claude used, a page at a
time as you scroll. Resume, Fork and Export are at the top of it, and Open
session once a session holds the conversation. On the phone, Read is in
Start's Earlier.

Search conversations, above the list, finds words in what you or Claude said
in them, with a few lines around each match, marked with who said them, and
Read on each result. A conversation a session holds opens that session.
Session info lists the session's earlier conversations, with Read, Resume,
Fork and Export. Export saves a
conversation as a Markdown file.

Closing the window leaves the sessions running. The sessions and helpers
running when Flockdeck stops start again the next time it starts, whatever
stopped it: an update, Quit Flockdeck in Settings, Ctrl+C where
`flockdeck serve` runs, stopping its service, signing out, shutting down the
machine or a crash. They start one at a time, each resuming its conversation
in the permission mode it was last in, so a session can still reach its
helpers. Until it starts, a session says "Flockdeck is starting this session
again" in place of its terminal, on the machine and the phone, and its state
reads "starting again". A session that was in a turn when Flockdeck stopped
says "Flockdeck restarted during this session's turn, so the turn stopped
part way. Its conversation was resumed: tell it to carry on." A helper cut
off this way, or interrupted, is reported to its manager as stopped part
way. A session you ended stays stopped.

A session whose Claude Code ends unexpectedly, as when it crashes or its
process is killed, starts again by itself, resuming its conversation, and its
notice says why. One that ends four times in ten minutes is left stopped, and
says so; Resume starts it again. Ending Claude Code with /exit leaves the
session stopped.
One waiting at a question, such as Claude's question about trusting a folder,
does not hold up the others.

A session that was not started again says why on its row and tab, and on the
phone: Claude Code missing or too old, its folder gone, its project closed, or
a start that failed. A session whose conversation Claude no longer has starts
a new one and says it started fresh. The notice goes at the next start or the
next prompt.
Flockdeck starts when you sign in, so after a restart of the machine the
sessions come back on their own; see [Settings](settings.md#startup).

### A session that may be stuck

A session can hang in a turn: Claude Code's screen stops, or it waits on
something that never answers. Flockdeck marks a working session "may be
stuck", with the waiting dot, when for 7 minutes it writes nothing to its
terminal, sends no hook events, and its processes use no CPU and start or
end none. A long think or a long build keeps Claude's spinner moving, so it
is not marked. Time the machine spends asleep does not count, so waking it
marks nothing.

The session's tab and the phone show "This session may be stuck" with
Restart and End, each asked about first. Restart resumes its conversation.
After 10 minutes marked, the desktop app lists the session under Needs you
in its tray and counts it in the badge, and a phone with push on for
waiting sessions is told, as for a session that waits. A browser window shows
a notice, "*name* may be stuck: restart it to resume its conversation", and a
system notification when you are away; several join into one, such as "2
sessions may be stuck: *names*".

Any output, hook event or CPU use takes the mark away at once. Flockdeck
never restarts or ends a session on its own.

### The conflict forecast

Flockdeck asks git, for each session's working tree, whether its changes would
conflict with another session's or with the project folder's branch. A
session that would says so on its row, here and on the phone: "Predicted to
conflict with" each other session and how many files. Clicking it, or "Show
the conflict forecast" in the row's menu, opens Worktrees, and the status bar
counts the predicted conflicts. The forecast is read again after a git change,
and at most every 10 seconds while files change.

When two worktrees become predicted to conflict, a notice says so straight
away, with the branches and the files, while the sessions in them can still
change course. Worktrees, on the notice, opens the merge order. Each pair is
told once. When a merge leaves a worktree predicted to conflict with the
project folder's branch, the notice says to rebase that worktree onto the
branch, so its conflicts are resolved in the worktree before it merges.

## Roles and helpers

A role is a name, a model, a briefing given to each session that has the role,
and whether it "Can start helpers". The role's dialog says what each does: a
session that can start helpers hands parts of its task to helpers, each with
your approval, and a manager needs it; the briefing is instructions every
session in the role gets before its task, such as what it may change and how
it reports back. Once a provider besides Anthropic is set
up, a role can name a provider too; its sessions then run the model that
provider is set to. Flockdeck comes with three: manager, which
can start helpers, worker and reviewer. Change them, or add your own, under
Roles on the Team page (Alt+5, or Cmd+Option+5 on a Mac).

A session whose role can start helpers gets three tools from Flockdeck:

- `spawn` starts a helper session on a task, in a worktree of its own if the
  session asks for one. Flockdeck asks you first, showing the task, worktree,
  model, role, provider and permission mode, named as in New session, such as
  "Accept edits (acceptEdits)", with Start helper, Refuse and Later. With
  more than one waiting, it says how many more wait for an answer, and has
  Start all and Refuse all, which list the helpers and ask once. For a helper
  with no worktree of its own, the Worktree line says "none, so it works on
  the same files as *manager*". Later, or
  Esc, leaves the helper waiting in Team; only Refuse refuses it. "Ask before a
  session starts a helper", in Settings, "This project", turns the question
  off for that project, and the question says so. In a project folder that holds several repositories,
  the worktree is of the repository `spawn`'s `repos` names, such as `api` or
  `libs/shared`. A session in one repository's checkout gets a worktree of
  that repository. A session working in the project folder itself, when it
  names none, gets the repository of the file it changed last, and is asked
  to name one when it has changed none. The question shows the repositories.
- A task that spans repositories names each of them in `repos`, up to
  eight. The helper gets one branch in each, in a worktree set: a folder
  beside the project folder, named like a worktree (`acme-login` for the
  project folder `acme` and the branch `login`), with each repository's
  worktree at its own path, such as `acme-login/api` and `acme-login/web`.
  Paths read as they do in the project folder. If the branch name is taken
  in any of the repositories, nothing is made. The helper's result names
  each commit and file by its repository, such as `api: 1a2b3c4 Check the
  session cookie` and `web/login.ts`.
- `wait` waits until one of its helpers finishes, runs out of Claude usage,
  needs you or exits. A helper that ran out reports what ran out and when it
  resets.
- `result` reads a helper's state, final answer, branch, commits and changed
  files.

A session runs at most four helpers at once, and the machine at most eight.
A helper that has answered keeps running, and its place, until it is ended.
At the limit, the lead's line in Team says so, such as "4 of 4 helpers
running, the most at once: end *names*, finished, to start another", and
"End 2 finished helpers" ends them in one. A lead asking for another is told
which finished helpers to ask you to end. When the machine's limit is the one
reached, Team says "8 of 8 helpers on this machine, the most at once: another
starts when one is ended" on each session that starts helpers. Each running helper has End in Team, and each
helper's line says what it has cost.

A lead's tab says how many helpers run and names each one waiting or out of
usage, "which only you can answer", with Open to go to it and Show in Team.
The lead's screen on the phone has the same line.

When a helper finishes, its final answer goes back to the session that
started it. There is no other messaging between sessions. The helper's tab
says "Finished. Its answer went back to *manager*.", with Review its branch
when it has a worktree of its own.

A helper finishing is also told to you, in the window and by the browser's
notification or the desktop app's system notification where that is on, even
if "Also when a session finishes its turn" is off. The desktop app tells it
with its window closed too. A helper with a worktree of its own has Review on the notice,
which opens its branch's diff and merge card; on the phone it opens Review
for the helper's folder. "When a helper finishes", under Notifications in
Settings, turns these notices off.

A helper's turn end is told only if the helper is still finished 20 seconds
later, since its lead often sends it the next prompt at once, and the phone
is pushed on the same terms. If a helper goes back to work after it was told,
it is taken out of the notice, which goes once none is left. Waits and
sessions out of usage are told at once.

The Team page shows who started whom, and each finished helper's answer. A
running session's detail has a message box, "Message to *name*", with Send:
what you send is typed into its session as soon as it waits at its prompt,
after anything queued, and Team stays where it was. Its reply is in its
session. A manager that ended while its helpers ran says they are still at
work and their answers are kept for when it is resumed. A manager closed
while its helpers work stays in the tree as "A closed session", with its
helpers and their answers under it. A
session that is not working while its helpers are says "waiting on" them by
name, in the Team view and graph, until each answers or ends.
Its first line counts the helpers waiting, working, finished and stopped. Each
helper waiting for an answer is listed with Start helper and Refuse, so
several can be answered in any order, and with two or more, Start all and
Refuse all. A helper that ended without an answer reads "stopped without an
answer". Each answer, under the session that started the helper, has Open
session and Review branch. When answers are waiting to be read, Send to
*name* now gives them to that session as soon as it waits at its prompt,
rather than at its next turn. Review finished opens the review of a finished
helper's branch, and then Next finished opens the next, with "Reviewing 1 of
3 finished" and the branch's name beside it. Right-click a session in Team
for its menu: Rename, Session info, Review its branch, Merge its branch and
the rest. In the Team tool window, a helper that has ended opens the Team
page with it picked and what it returned, and Show in Team, beside the
summary line such as "1 helper: 1 finished", opens the Team page. Once
another project has a team, the Team tool window has a Show switch, "This
project" and "All projects *N*". All projects lists each team under its
project's name with its helper count, such as "3 helpers: 1 waiting, 1
working, 1 finished", and Switch to for a project that is not the one open.
The count names each helper once, in this order: waiting, which includes out
of Claude usage, may be stuck, working, idle, finished and stopped.
Clicking a helper opens its session in its own project, and an ended helper
opens in its project's Team page. Under each
session, three or more helpers that have ended fold into one row, such as
"4 ended helpers"; click it to show them, and "Fold 4 ended helpers" to fold
them again.
Each session in it says what it is doing, with the tool it is using, and how
many files it has edited, such as "worker, working: Edit, 3 files edited".
A helper with a worktree of its own has Review branch next to Open session,
which opens its branch's diff and merge card. A helper in a worktree set has
Review for each repository instead, such as Review api and Review web: each
branch is reviewed and merged into its own repository on its own. Each of
the set's worktrees is also listed under its repository in Worktrees, and
removing the last of them removes the set's folder. To
hand a larger piece of work to a manager, describe it under "Start a team" and
press "Start manager session". If no role can start helpers, the button says
to tick "Can start helpers" on one under Roles.

## Choose a provider

Sessions run on Anthropic unless something names another
[provider](settings.md#providers). A session runs on the first provider named
by:

1. the session itself: Provider, under Options in New session or the phone's
   Start;
2. its role: Provider in the role, under Roles on the Team page;
3. its project: "Provider for new sessions", in Settings, This project.

The model is the one the session names. Without one, a session on another
provider runs the model that provider is set to, since a Claude model name
means nothing to its server. A session on Anthropic runs its role's model,
or else its project's.

A helper runs on the provider `spawn`'s `provider` names, by name or id,
else its role's, else the provider of the session that started it.

A session on another provider has the provider's name beside it in the
Sessions list and in its tab's header. For a local provider, New session
shows what its server, Ollama or mlx-asm, is doing. A session whose server does not
answer, or whose model cannot load, is refused with the reason. In Team on
the machine and on the phone, a helper on another provider has its badge too.

A model's download can be stopped with Cancel download, on the provider's
page in Settings and on the phone; what came down is kept, so downloading it
again goes on from there. At the first size Ollama gives, Flockdeck stops a
download the disk has no room for, such as "*model* needs about 11.8 GB more,
and the disk that holds *folder* has 5.0 GB free", and one larger than the
machine's GPU memory, such as "*model* is about 18.0 GB, more than this
machine's 8.0 GB of GPU memory, so it would download and then not load".
Each says what to do. A disk that fills during the download is said so.

When Ollama stops by itself, it is started again for the sessions still using
it, once a minute at most. If it stops again within the minute, its sessions
cannot go on: check Ollama, then restart them.

## When Claude runs out

When a session's turn on Anthropic stops because Claude's usage limit is
reached or its credit has run out, its state reads "out of Claude usage",
with the reset time when known, and it counts with the sessions waiting for
you. Flockdeck says so in a notice: "*name* is out of Claude usage: continue
it on *provider* or wait", naming the provider the tab offers first, or, with no provider but Anthropic, "add another provider to continue
it meanwhile, or wait". The session's tab shows "Claude's usage limit is reached" or
"Claude's credit has run out", with the time it resets when Flockdeck knows
it. Flockdeck knows it from Claude Code's status line, once "Read limits from
the status line" is on (see [usage](#usage)); a five-hour or seven-day window
at 100% counts as the limit reached too.

The tab offers to continue on another provider meanwhile:

- Continue locally starts the session again on another provider and resumes
  its conversation. With one provider besides Anthropic the button names it,
  as "Continue on Local (Ollama)"; with several, pick one under "Continue
  on", and the button names the one picked. The project's provider comes
  first, else the first local one. When the provider picked is local and its
  model is not downloaded, or its download failed, the notice has Download
  model and shows the download's progress; Continue waits, saying "Download
  its model first" or "Its model is still downloading".
- Wait leaves the session as it is and says "Waiting for Claude's usage to
  reset at *time*. Send the session a message then to carry on.", or, when
  credit has run out, "Waiting for Claude's credit. Once you've added credit,
  send the session a message to carry on.", with Continue elsewhere instead
  to choose a provider again.
- With no other provider, Add a provider opens Settings, Providers at the
  Add field.

After a move, a screen reader hears "*name* continues on *provider*", and
the focus goes to the nearest control outside the notice.

Nothing moves a session unless you choose to. A session that ran out
stays so, after a restart too, until the limit resets, you send it a prompt,
or you move it.

Once Claude can be used again, the Sessions list says "Claude can be used
again" and names the sessions still on another provider, with "Move *N*
sessions back", which starts each again on Anthropic, resuming its
conversation, and Not now. Only sessions between turns move. One still in a
turn is named as offered once its turn ends, and any that can't be moved
back is named with the reason. After a move back, a screen reader hears
"*name* is back on Anthropic".

Credit that runs out has no reset time, so only you know when it is back.
While it lasts and sessions have moved off, the Sessions list names them
under "Claude's credit has run out", with "I've added credit". Press it once
you have added credit, and the notice becomes the offer to move them back.
A usage limit with no reset time offers "Claude's usage is back" in the same
way. Only an Owner device can press either.

While the limit is reached, New session and the phone's Start warn that a
session on Anthropic would stop at its first prompt, and suggest another
provider under Options.

A session started with an API key has no usage limit to wait for, so a rate
limit on it, which passes in moments, does not mark it out of usage, unless
Claude's limit is already known to be reached. A session
on another provider that reaches that server's limit is not marked either.

The push to paired devices, in Settings, Notifications, has an "Out of
Claude usage" column, on for every device until you turn it off.

## Usage

Usage, at the top right, lists each session's CPU and memory. Its one switch,
"Read limits from the status line", also shows each session's context, and
either the limits of a Pro or Max sign-in or the cost on an API key, for
sessions started after you turn it on. The cost is what Claude Code reports,
not your bill.

## Worktrees

Alt+4 (Cmd+Option+4 on a Mac) opens Worktrees, a table of the project's
folders: the project folder itself and every worktree, with its branch, the
sessions running in it and its state, "clean", "merged" or the number of
changed files.

Overlap names files changed in more than one worktree, and sessions sharing a
folder, and says which of those git predicts will conflict.

State also says how many commits a worktree's branch is behind the project's
branch. At 20 or more it is marked stale. "Rebase onto *branch*...", in the
row's menu, replays the branch on top of the project's branch. It is refused
while the worktree has uncommitted changes, and asks a second time when a
session is running there, since its files change under the session. A rebase
that stops on conflicts leaves them in the worktree's Changes.

Merge gives each branch's place in the merge order: "merges cleanly now",
"conflicts with *branch*: rebase it first", or that it merges cleanly but the
named branches would need a rebase once it lands, with their files. Above the
table, "Can land first, breaking no other branch" names the branches to merge
first.

To make a worktree without starting a session, type a branch name under the
table and press Create worktree, or Enter. Each row has:

- Open session, for a worktree a session runs in.
- Review, to read the branch and merge it. See [review a branch](#review-a-branch).
- Changes, the worktree's uncommitted files.
- Git log, the branch's log.
- Remove, which deletes the folder. For a branch that is merged, "Remove with
  branch" deletes the branch too, since its commits are in the project's
  branch, and "Remove, keep branch" leaves it. The dialog names any ignored
  files that go with the folder, since git keeps no copy of them. A worktree a
  session is using says why it is kept.
- Discard work..., in place of Remove, for a worktree Flockdeck made whose
  branch has commits not merged or whose folder has changes not committed.
  It deletes the folder and the branch with that work, after a confirmation
  that counts what goes and names the sessions that end first. See [discard
  a branch's work](review.md#discard-a-branchs-work).

When a worktree's folder has been deleted by hand, "Prune N stale...", under
the table, drops git's record of it.

"Remove N merged...", under the table, removes every worktree whose branch is
merged and that has no uncommitted work and no session running in it,
together with its branch. The dialog lists them and any ignored files that go
with them, and the notice afterwards names any worktree that could not be
removed, and why.

## Review a branch

Review on a worktree's row opens its branch: the commits the project's branch
lacks and each changed file, side by side. A session working in a worktree of
its own has Review its branch and Merge its branch... in its menu, in
Sessions and on its tab. Leave a comment on a line to send it
to the session, as [git and review](review.md#comments-for-a-session)
describes.

Mark a file viewed to fold it away; the mark goes once the agent changes the
file again. The agent's uncommitted work shows in a group of its own, and a
hunk of its committed work can be undone, which takes it back out of the file
in its worktree as an uncommitted change the agent sees.

The merge card says whether the branch can merge into the project's branch,
and what blocks it, such as uncommitted changes in the project folder. Before
a merge it lists where it would conflict: each region's file and line, with
what each branch has there. Then "Rebase onto *branch*..." on the card replays
the branch on the project's branch first, so the conflicts are resolved in
the worktree, and "Ask *session* to resolve them" has the session that made
the branch do that rebase in its own worktree. It runs the project's own checks once you have
allowed them, and counts those that passed, failed, are running and have not
run. Merge... shows the exact
commit and the commit it goes into before anything is merged.

Checks are commands, such as tests or a linter, that run before a merge. Each
is a name and a command in `.flockdeck/checks.json`, which each branch reads
from its own copy. With none, Review's Checks offers Create checks.json, which
makes the file in the project folder with one check to fill in and opens it.
Under a branch's review it says "Made .flockdeck/checks.json in the project
folder. A branch has its checks once it has the committed file."

The History line of that dialog says whether the project's branch has moved
since the branch started. If it has not, Fast-forward sits next to Merge: it
moves the project's branch to the branch's last commit, so the history stays
a line with no merge commit. Merge always adds a merge commit. Whenever the
branch is merged, the card offers Remove worktree..., which removes the
worktree and its branch after the usual confirmation. Once you merge from the
card, it also offers End session... for the sessions still running in that
worktree, and Merge is no longer its main button. A merge that stops on
conflicts lists the files still in conflict on the card, each with Open, and
offers Abort merge..., then Commit merge once none are left. "Ask *session*
to resolve them" comes back once the merge is aborted.

A worktree in a worktree set has Merge all... on its card, which merges every
repository's branch of the set after one confirmation (see [merge a worktree
set](review.md#merge-a-worktree-set)). A branch you don't want has Discard
work... on its card, which deletes its worktree and branch without merging
(see [discard a branch's work](review.md#discard-a-branchs-work)).

Ask for changes..., on the merge card, sends what to change to the session
working in that worktree, a helper before any other. It is queued as Queue
prompt queues a prompt: Claude gets it at once if it waits at its prompt, or
when its turn ends, and a prompt already queued stays ahead of it. A worktree
whose session has ended says to resume the session first.
[First run](first-run.md#try-it) walks through one merge.
