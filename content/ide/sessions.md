# Sessions and worktrees

A session is one Claude Code process, with its terminal in a tab. Flockdeck
runs as many as you start, each in its own git worktree and branch unless you
choose otherwise, so they don't edit each other's files. This page covers
starting and following sessions, the helpers a session can start, and the
Worktrees page where you review, merge and remove their branches.

## Start a session

"+ New session", at the top right, opens the form.

- Folder. "New worktree" is selected first: the session gets a new branch, in
  a folder of its own next to the project named `<project>-<branch>`. Type the
  branch name in Branch. The other choice, the project's name with
  "(shared)", runs the session in the project folder itself.
- Name, shown on the session's tab and in the lists. Left empty, the session
  takes the start of its first message, or else its branch.
- Role. See [roles and helpers](#roles-and-helpers).
- Model, Permission mode and Effort. "Claude's own default" and "Your
  setting" leave them to your Claude Code settings.
- First message, sent to Claude as the session starts, with any images you
  attach.

The form shows the exact `claude` command it will run. Start session, or
Ctrl+Enter (Cmd+Enter on a Mac), starts it. Start session stays grey, and says
why, until the form is complete: a new worktree needs a branch name.

## Follow your sessions

Alt+2 (Cmd+Option+2 on a Mac) opens Sessions. Each row shows the session's
state:

| State | Meaning |
| --- | --- |
| working | Claude is running. |
| waiting | Claude needs your answer, to a permission request or a question. The row says what for. |
| finished | Claude ended its turn. |
| exited | The process has stopped. |

The status bar counts the sessions waiting, and Alt+J and Alt+K (Cmd+Option+]
and Cmd+Option+[ on a Mac) go to the next and previous one that needs you.
Under Notifications in Settings you can have the browser tell you when a
session waits or finishes.

A row's menu has Rename, Restart (Resume once it has exited), Session info,
Attach image, Find in terminal and End session. Earlier, at the top of
Sessions, lists this project's earlier Claude Code conversations, including
ones you had outside Flockdeck, and resumes any of them as a session.

Closing the window leaves the sessions running. Settings, Updates, "Stop every
session and quit" stops them and the host; their conversations can be resumed
afterwards.

## Roles and helpers

A role is a name, a model, a briefing given to each session that has the role,
and whether it "Can start helpers". Flockdeck comes with three: manager, which
can start helpers, worker and reviewer. Change them, or add your own, under
Roles on the Team page (Alt+5, or Cmd+Option+5 on a Mac).

A session whose role can start helpers gets three tools from Flockdeck:

- `spawn` starts a helper session on a task, in a worktree of its own if the
  session asks for one. Flockdeck asks you first, showing the task, worktree,
  model, role and permission mode, with Start helper and Refuse. "Ask before a
  session starts a helper", in Settings, "Claude and API keys", turns the
  question off.
- `wait` waits until one of its helpers finishes, needs you or exits.
- `result` reads a helper's state, final answer, branch, commits and changed
  files.

When a helper finishes, its final answer goes back to the session that
started it. There is no other messaging between sessions.

The Team page shows who started whom, and each finished helper's answer. To
hand a larger piece of work to a manager, describe it under "Start a team" and
press "Start manager session". If no role can start helpers, the button says
to tick "Can start helpers" on one under Roles.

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
folder, so you can see two lines of work meeting before you merge them.

To make a worktree without starting a session, type a branch name under the
table and press Create worktree, or Enter. Each row has:

- Open session, for a worktree a session runs in.
- Review, to read the branch and merge it. See [review a branch](#review-a-branch).
- Changes, the worktree's uncommitted files.
- Show git history, the branch's log.
- Remove, which deletes the folder. The dialog names any ignored files that go
  with it, since git keeps no copy of them. A worktree a session is using says
  why it is kept.

When a worktree's folder has been deleted by hand, "Prune N stale", under the
table, drops git's record of it.

## Review a branch

Review on a worktree's row opens its branch: the commits the project's branch
lacks and each changed file, side by side. Leave a comment on a line to send it
to the session, as [git and review](review.md#comments-for-a-session)
describes.

The merge card says whether the branch can merge into the project's branch,
and what blocks it, such as uncommitted changes in the project folder. It runs
the project's own checks once you have allowed them. Merge... shows the exact
commit and the commit it goes into before anything is merged.
[First run](first-run.md#try-it) walks through one merge.
