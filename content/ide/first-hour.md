# Your first hour

This tutorial takes you from installing Flockdeck to a merged branch, with a
helper, a review and a phone on the way. Keys are given for Windows and
Linux, with the Mac's in brackets. Each step links to the page with the
details.

## Install

On macOS or Linux, run the install script in a terminal:

```sh
curl -fsSL https://flockdeck.ai/install.sh | sh
```

On Windows, run `flockdeck_windows-installer.exe`, or the script in
PowerShell:

```powershell
irm https://flockdeck.ai/install.ps1 | iex
```

Flockdeck needs git and Claude Code 2.1.269 or later. Start the desktop app:
Flockdeck in the Start menu, or in Applications on a Mac. It starts the host
and opens its window. [Install](install.md) and [First run](first-run.md)
cover the other ways, such as a browser tab with `flockdeck serve`.

## Open a folder

The first screen says "Open a project". Press **Choose folder...**, pick a
folder of code and press **Choose this folder**, or type its path in the box
and press Enter. The folder can be one git repository or a folder that holds
several.

If Claude Code is missing, too old or not signed in, the first screen says
so, with **Install Claude Code**, **Update Claude Code** or **Sign in**, and
**Check again** once you have fixed it. **Update Claude Code** opens a shell
in the dock and runs the update there.

The file tree opens on the left. Alt+1 to Alt+5 (Cmd+Option+1 to
Cmd+Option+5) open Files, Sessions, Changes, Worktrees and Team, and F1 lists
every key.

## Start your first session

Click **+ New session** at the top right. **New worktree** is chosen first,
with a branch name such as `session-1`: the session gets that branch in a
folder of its own beside the project, so it never edits the files another
session is working on. Type a first message, such as what you want changed,
and press **Start session**, or Ctrl+Enter (Cmd+Enter).

The session opens in a tab with Claude's terminal, and its state shows on the
tab: working, waiting or finished. Alt+2 (Cmd+Option+2) opens **Sessions**,
which lists every session by project. When Claude asks for permission, the
tab says "waiting", the status bar counts the sessions waiting, and Alt+J
(Cmd+Option+]) goes to the next one. **Needs you**, in Search (Ctrl+P), lists
the waiting sessions and answers a permission prompt in place, with
**Allow**, **Deny** and a reason. While Claude works, **Queue prompt**, in
the session's header, takes your next instruction and types it in once Claude
waits at its prompt.

[Sessions and worktrees](sessions.md) has the rest.

## Let a session start a helper

A session whose role can start helpers can hand part of its work to a helper
session. Open **+ New session**, then **Options**, and pick the **manager**
role, which comes with Flockdeck and can start helpers. Ask it for something
with parts that can be done at once.

When the session calls `spawn`, Flockdeck asks you first. The question shows
the task, the worktree, the model, the role and the permission mode, with
**Start helper**, **Refuse** and **Later**, and says how many more helpers
wait for an answer. **Later**, or Esc, leaves the helper waiting in **Team**,
where you can answer it with the others. "Ask before a session starts a helper", in Settings, **This project**,
turns the question off for that project.

Each helper works in a worktree of its own. Alt+5 (Cmd+Option+5) opens
**Team**, which shows who started whom, what each helper is doing and what
the finished ones answered. When a helper finishes, a notice tells you, with
**Review** for its branch.

[Roles and helpers](sessions.md#roles-and-helpers) covers the tools and the
roles.

## Review with line comments

Choose **Review its branch** in a session's menu, or press **Review** on its
row in Worktrees (Alt+4, or Cmd+Option+4). Review lists the commits the
project's branch lacks and shows each changed file side by side. Ctrl+F7
(Cmd+F7) goes to the next change and Alt+Down (Option+Down) to the next file.

To comment, click a line's number, or click the first and Shift-click the
last for several lines. Type the comment and press **Comment**, or
Ctrl+Enter. The bar above the diff counts your drafts: press **Send to** with
the session's name, and the session gets every draft as one prompt, with each
file, line and quoted code. If Claude is busy, the prompt waits in the
session's queue until Claude is back at its prompt. Press **Resolve** on a comment once the session
has dealt with it. **Ask for changes...**, on the merge card, sends a
free-form request the same way.

[Comments for a session](review.md#comments-for-a-session) has the details.

## Merge, and resolve a conflict

The merge card says whether the branch can merge into the project's branch.
Before you merge, it lists where the merge would conflict, with each file and
line and what each branch has there. To keep the project's branch clean, you
can avoid the conflict first: **Rebase onto *branch*...**, on the merge card
or in the worktree's row menu in Worktrees, replays the branch on the
project's branch, and the conflicts are resolved in the worktree instead.
**Ask *session* to resolve them**, on the same card, has the session that
made the branch do it.

Confirm merge, beside the diff, lists the commits the merge takes in. Press
**Merge...**. The dialog shows the exact commit and the commit it goes into,
and **Merge** does it. If git stops on a conflict:

1. The first conflicting file opens in the merge editor: yours on the left,
   the result in the middle, theirs on the right. The merge card lists
   every conflicting file, each with **Open**, and has **Ask *session* to
   resolve them** and **Abort merge...**, which puts the project folder
   back as it was.
2. For each block, take yours, theirs or both with **Take yours**, **Take
   theirs** or **Keep both**, or edit the result. Ctrl+F7 (Cmd+F7) goes to
   the next block.
3. Press **Apply** to save the file and mark it resolved. The next
   conflicting file opens in its place, and Flockdeck says when none are
   left. The card in Changes (Alt+3) counts the files still in conflict, and
   **Resolve next conflict** opens the next.
4. Press **Commit merge**, on the notice after the last file or on the card,
   to commit the merge and finish it.

**Abort merge**, on the card, puts the project's branch back as it was.

Once the branch is merged, the merge card offers **End session...** for the
sessions still in that worktree and **Remove worktree...** to remove it with
its branch. [Git and review](review.md#when-git-stops-for-conflicts) covers
rebases, cherry-picks and the conflict editor's other buttons.

## Pair a phone

At the computer, turn Flockdeck Remote on in Settings, **Remote and
account**, under "Remote access". The first time, it asks you to confirm your
email address.

Then, in Settings, **Devices**, press **Pair a device**. Scan the QR code with
your phone's camera, or open the link it shows there, and name the phone. The
phone shows a 40-digit safety code, and the dialog on the computer moves on to
it: check that every digit matches before you confirm. The dialog then asks
whether to make the phone an Owner, which can type, change files and commit
from it; **Grant access** does it, and Cancel leaves it Watch, which can look.
**Make Owner...** and **Make Watch...** on its row in Settings, **Devices**,
change the role later.

On the phone, Sessions lists what needs you, and a permission prompt comes as
a card with **Allow** and **Deny**. A phone can also pair without the
computer's link: under **Other ways to pair**, it asks for a link by email,
and joins as Watch until you choose **Compare codes, then make Owner...** on
its row at the computer.

[Pairing and roles](pairing.md) and [Phone](phone.md) have more.

## When something goes wrong

Run `flockdeck doctor` in a terminal. It checks Claude Code, git, the host,
the data folder, the relay and each project, and says what to do under each
warning. **Check this machine**, in Settings, **Help and logs**, shows the
same report, and that page also opens the Flockdeck log.

[Troubleshooting](troubleshooting.md) lists common messages and what to do
about each, and [common questions](troubleshooting.md#common-questions)
answers what new users ask most.
