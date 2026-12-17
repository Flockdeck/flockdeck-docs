# Git and review

Changes (Alt+3) lists the uncommitted files of the open checkout, with the
commit box and Fetch, Pull and Push.

In a project folder that is not a git repository, Changes, Worktrees, the
git log, branches and the phone's Review say "This folder is not a git
repository" and offer Create a git repository. It makes the folder a repository with git's own first
branch, commits nothing, and lists the folder's files as changes for your
first commit. Files, the editor and Claude work either way. New session
offers it too, under "This folder is not a git repository, so sessions share
it and get no branch or worktree of their own."
 Review shows a worktree's checks, its
diff against the branch it merges into, and the merge. This page covers
reading history, branches, comparing, committing, stashing, reverting, and
sending review comments to a session.

## Projects with several repositories

A project folder can be one git repository or hold several, such as a folder
of related clones opened as one project. Flockdeck looks for repositories up to
three folders down. It skips hidden folders, package and build folders such as
`node_modules`, `vendor` and `dist`, linked worktrees and submodules, and
notices a repository cloned in or removed within 15 seconds. Files, search and
the editor cover the whole folder, and files outside every repository are
there too.

Changes shows every repository at once, each in a group with its branch and
how far it is ahead or behind. The repository of the file open comes first,
then those changed most recently, and each group appears as soon as its
status is read. After that, a group is read again only when something changes
in its repository. Click a repository's name to close its group; a closed
group is not read until it is opened again. Its menu has "Show only this
repository", Git log and Review.

One commit message serves them all: Commit takes the checked files of each
repository and makes one commit in each, with the same message, and says how
many it commits to, as "Commit to 2 repositories". Fetch fetches every
repository, and Pull and Push act on each repository with commits to pull or
push, naming how many.

The Repository list in the header of Changes picks one repository instead.
Changes then works as in a project of one, with Amend, Stash, Branches and the
Push dialog, for that repository.

Elsewhere git works on one repository at a time:

- Branches, the Push dialog and Stashes act on the repository picked, or the
  one that holds the file open.
- The git log, blame, the changed-line marks, Compare with a branch or commit,
  and the history of selected lines read the file's own repository. A file in
  no repository has local history only.
- New worktree, on the Worktrees page, and New session, for a session in a new
  worktree, have a Repository field, which starts at the repository of the
  file open. The worktree is made next to that repository, inside the project
  folder.
- Worktrees lists every repository's worktrees. Review, the merge card, the
  merge order, rebasing and the conflict forecast compare each branch with its
  own repository's checkout.
- Search, Replace in files and local history follow each repository's
  `.gitignore`.
- Language servers get each repository as a workspace folder, so each Go
  module or package is its own. Run configurations offer the `package.json`
  scripts of every repository, each to run in its folder.
- On the phone, Review groups the changes of every repository in the same
  way, with the same Repository list, and Start asks which repository a new
  worktree is of.

A project folder that is itself a repository has no Repository list, and
works as it always has.

## Git log

Git log, next to Review under the commit box in Changes, lists the commits of
the open checkout. Git log in a worktree's menu lists that worktree's
commits. For one file, "Show git history" is in the editor's menu,
the file's tab menu, the file tree and the menu of a row in Changes. A file's
log follows it through renames. A merge commit's line starts "Merge of 2
branches", in the log and in Compare branches.

Branch, above the commits, picks whose commits to list: "This folder", or
one of the project's local branches, the one with the newest commit first. A branch's log
opens as its own tab, named after the branch. A file's log keeps to that
file on the branch you pick. A Watch device can pick a branch too. A branch
made or deleted while the log is open shows in the list straight away.

Git reads a short name by its own order, so a branch named like a commit's
short id, or a tag and a branch with one name, could mean two things. When a
name the window sends could, Flockdeck refuses it and names both readings,
instead of acting on whichever git takes first. Pick it from a list, or name it
in full, such as refs/heads/fix.

Each row has the commit's subject, author, date and short id. When Flockdeck saw
a session make the commit, "by" and the session's name follow the author. Load
more shows the next 100 commits. The menu on a row has Show commit, Copy
commit id, and for a file's log, Show diff of this file, "Show the file at
this commit" and Compare with the working copy. "Show the file at this
commit" opens the file read only as that commit had it, under its name then
if it has been renamed since.

"Filter by author", "Filter by message" and "Filter by path", above the
commits, narrow the log. Author and message match their text anywhere,
ignoring case. The path keeps to a file or folder; "Show git history" in a folder's menu in the file tree opens the
log of everything under it. A narrowed log does not offer Undo commit,
Reset or Rebase.

"Undo last commit...", under the commit box, and "Undo commit..." on the
newest commit of the log, take the last commit off the branch and leave its
changes staged, with its message back in the commit box. A merge commit or
the first commit cannot be undone this way.

"Compare with the working tree", on a commit of the log, and "Compare with
branch...", under the commit box, list the files of the working tree that
differ from that commit or branch. Click one to open it beside the working
copy. Files not yet in git are not listed.

"Compare branches...", under the commit box, opens a tab with two branch
picks, the branch checked out already picked in the first. Once you pick the
first, the second takes the focus. It lists the
commits in the second branch that the first does not have, and those in the
first that the second does not have, newest first. Swap turns the two
branches round. Click a commit to open it. "Compare with" in [Branches](#branches) opens the same tab for the
branch you picked. On the [phone](phone.md), "Compare branches..." is under
the branch name in Review. A Watch device can compare branches too.

A commit opens in a tab with its author, date, message and the files it
changed. Click a file for the diff of that commit, or "Compare with working
copy" beside it for the file at that commit next to the working copy.

## Branches

The branch name at the foot of Changes opens Branches, which lists the local
branches, the one with the newest commit first, and the remote branches.
Filter narrows both lists. Under a local branch's name it says when the branch
is checked out here or in another worktree, which remote branch it tracks, and
when it has commits that the branch checked out does not.

Pick a branch to see what you can do with it:

- Check out. With changes you have not committed, Flockdeck asks first:
  "Check out *branch* with your uncommitted changes?", with Bring them, Stash
  and check out, and Cancel. Bring them carries the changes across,
  uncommitted. Stash and check out stashes them as "Before checking out
  *branch*" and checks the branch out clean; the stash waits in Stashes, to
  apply on either branch. If git refuses to carry them, because the other
  branch changes the same files, Flockdeck offers the stash. A remote branch
  is checked out as a new local branch of the same name that tracks it. A
  branch checked out in another worktree cannot be checked out here: the
  message names the worktree, and says to open it or make a new branch from
  the branch. Deleting such a branch says to remove that worktree, or check
  out another branch there, first.
- New branch from here, which asks for a name and checks the new branch out.
- Merge into the branch checked out, or rebase the branch checked out onto it.
- Compare with the branch checked out (see [Git log](#git-log)).
- Rename.
- Delete, which deletes a merged branch at once; the notice offers Undo,
  which makes the branch again at the commit it was at. A branch with
  commits that are not merged anywhere asks "Delete *name* anyway?" first,
  since deleting it can lose them, and Undo puts it back too.

### Tags

Branches also lists the tags, newest first, with the commit each is on and an
annotated tag's message. Filter narrows them too. Pick a tag to:

- start a new branch from it;
- Push tag, which sends it to the remote the branch pushes to;
- Delete, which deletes it here only, at once. The notice "Deleted the tag
  *name*." offers Undo, which puts it back. If the tag was pushed, the remote
  keeps it.
- "Delete here and on the remote...", which asks "Delete *name* on the remote
  too?" first, since anyone who fetched the tag keeps it and anything that
  points at it, such as a release, loses it. This cannot be undone.

A machine running a version before v1.0.36 asks before deleting a tag here,
and the question says this cannot be undone.

The git log shows each tag beside the commit it is on. "New tag here..." in a
commit's menu asks for a name, checked as a branch name is, and an optional
message. With a message the tag is annotated; without one it is lightweight.

In the git log, the menu on a commit has:

- "New branch from here..." to start a branch at that commit;
- "New tag here..." to tag it (see [Tags](#tags));
- Cherry-pick, to apply that commit's changes to the branch checked out as a
  new commit;
- Revert commit, to add a commit that undoes that one. A merge commit cannot
  be cherry-picked or reverted;
- "Reset branch to here...", in the checkout's own log, for any commit but
  the newest. See [Reset](#reset);
- "Rebase the commits after this...", in the checkout's own log, when the
  commits above it up to the newest are a straight line with no merge
  commit. See [Interactive rebase](#interactive-rebase).

To cherry-pick or revert several commits at once, Ctrl+click (Cmd+click on
a Mac) each one, or click one and Shift+click another to take every commit
between them. "Add to selection" in a commit's menu does the same where
there is no keyboard. The log says how many are selected. The menu on any of
them then has "Cherry-pick N commits" and "Revert N commits". With exactly
two picked, it also has "Compare these two", which lists the files that differ
from the older commit to the newer; each opens with the older on the left and
the newer on the right. A Watch device can pick commits and compare them, but
not cherry-pick or revert. A cherry-pick
applies them oldest first, and a revert undoes them newest first, so each
applies on top of the one before. A commit whose changes are already on the
branch is passed over. If one of them conflicts, git stops there, and the
card on Changes says which commit it stopped at and how many are left (see
[When git stops for conflicts](#when-git-stops-for-conflicts)).

### Reset

"Reset branch to here..." opens a dialog that says what the reset takes away
before anything moves: how many commits leave the branch, and how many of
those are on no other branch or tag. Choose how your files are left:

- Mixed, the default, leaves your files as they are, with the changes those
  commits made unstaged.
- Soft leaves your files as they are, with those changes staged.
- Hard makes your files as they were at that commit. The changes those
  commits made are dropped, and so are uncommitted changes, which the dialog
  names file by file. [Local history](editor.md#local-history) keeps a copy
  of each file it changes, and those changes come back only from there.

Once the reset is done, the notice offers Undo, which moves the branch back
to where it was, in the same mode, while the branch is still where the reset
left it. If a commit was made after the log was shown, the reset is refused.

### Interactive rebase

The rebase dialog lists the commits after the one you picked, oldest first.
Move a commit with Up and Down, and choose what happens to each:

- Pick keeps it as it is.
- Reword keeps its changes with a new message, typed in the dialog. If the
  commit's whole message can't be read, the dialog says so and keeps only
  what is shown; choose Reword again to read it again.
- "Squash into the one above" folds its changes into the commit above it in
  the list, and adds its message to that commit's.
- "Fix up into the one above" folds its changes in and drops its message.
- Drop leaves it out.

Rebase stays unavailable while the plan would change nothing, starts with a
squash or fix up, or rewords a commit to an empty message. If a commit was
made after the log was shown, the rebase is refused.

If some of the commits are already on the branch's upstream, Flockdeck asks
a second time before rewriting them. Anyone who has them keeps the old ones,
and pushing the rewritten branch then needs a force push with lease (see
[Push](#push)).

A rebase that stops for a conflict shows the rebase card, as any rebase does:
resolve the files, then continue or abort.

### When git stops for conflicts

A merge, rebase, cherry-pick or revert that conflicts opens the first
conflicting file in a conflict tab, and Changes shows a card for what is
under way.

The conflict tab is a merge editor with three panes: one side, the result and
the other side. Each side is named for what it is: in a merge, the branch
checked out and the branch being merged, such as main and readme; in a
cherry-pick or revert, the commit being picked or reverted. A rebase replays
your commits one at a time onto the new base, so its sides are "the new base"
and "your commit *id*", and a line above the panes says which is which. A
shelf or stash put back with conflicts has "your files" and "the shelf" or
"the stash", with buttons such as Take the shelf.

The side panes are titled with those names, and the middle one is "Result,
editable": the file with git's conflict markers, which you can edit. The side
panes are the result with each block still in conflict taken as that side,
so outside those blocks all three read the same. As one pane scrolls, the
others keep the same block beside it.

Each block in conflict is marked in all three panes, and the gutter beside
its first line has buttons: » in the left pane takes its side into the
result, « in the right pane takes the other, and + in the result keeps both,
the left side first. Take *main*, Keep both and Take *readme* above the
panes, or the Keep buttons in the columns below when they are shown, do the
same for the block the caret is in.
Ctrl+F7 and Ctrl+Shift+F7 (Cmd+F7 and Cmd+Shift+F7 on a Mac), or Next and
Previous above the panes, go to the next and previous block. F7 alone is
the debugger's.

When git wrote what both sides started from, the block the caret is in also
shows above the panes in three columns: one side, "Before both changes" and
the other, each with Keep. Flockdeck asks git for it in every merge, rebase,
cherry-pick, revert and stash it runs.

Apply saves the result and marks the file resolved. It cannot be pressed
while a conflict marker is left. Once none is left, by a side taken or by
hand, the editor says so and that Apply resolves the file. "Take *main* whole..." and "Take *readme*
whole..." resolve the file with one side as it was before, after asking, for
example, "Take a.txt whole from readme?"; the other side's changes to the
file are dropped, including those git merged without a conflict. Once a file is resolved, the next conflicting file opens in its
place. With none left Flockdeck says so, and for a merge the notice has
Commit merge. The card in Changes has Commit merge too once no conflicting
file is left: it commits the merge with git's message, or with the message
you typed in Changes.

A file that has no text to merge shows buttons in place of the panes. That is
a file one side deleted and the other changed, a file that is not text or is
too large to show, or a submodule that both sides moved to different commits.
A Keep button for each side, named for it, keeps that side, or its commit
for a submodule. Each shows only where that side still has the file. For a file,
Delete the file is there too.

On the [phone](phone.md), a conflicted file in Review says "Both sides changed
this file, so it has a conflict." Resolve conflict opens it, and so does a
merge that stops on a conflict. On a Watch device, it says an Owner device
can resolve it, or you can at the machine. In place of the merge editor,
each block shows its sides one under another, each with Keep, and Keep both
below them. Take whole and Apply work as on a larger screen, and so do the
buttons for a file with no text to merge. To edit the result by hand, or to
resolve a block whose sides git wrote unclearly, open it on a larger screen.

For a rebase, or a cherry-pick or revert, the card says which commit git
stopped at, with its subject. For a rebase it gives the step, such as
"commit 2 of 5"; for a cherry-pick or revert of several commits, how many are
left to apply.

The card also says how many files still conflict, and Resolve next conflict
opens the first of them. Resolve each file, then:

- for a merge, commit as usual: every staged file goes into the commit;
- for a rebase, a cherry-pick or a revert, press Continue on the card. With
  more commits to go, git goes on with them and may stop again at a later
  one. Continue waits until no file conflicts, and says why. When Continue
  applies the last commit, its notice offers Edit its message, which opens
  that commit's message with Amend ticked. A cherry-pick or revert of one
  commit can also be committed as usual.

"Skip commit", on the card of a rebase, cherry-pick or revert, asks first,
then leaves out the commit git stopped at, with its changes, and goes on with
the rest.

Abort on the card puts the branch back as it was before, and loses the
resolutions made so far.

Before a checkout, merge, rebase, cherry-pick, revert, stash or abort changes files,
[Local history](editor.md#local-history) keeps the files with changes and
the ones the operation will write over.

Flockdeck runs none of the repository's hooks for these. It refuses them in a
repository whose own git config names a filter, a merge driver or a signing
program, other than the standard Git LFS filters, since git would run that
program. Commit and amend are refused in such a repository too. A Watch device sees none of this, and only sees that a merge is under
way.

## Stash

Stash..., at the foot of Changes, puts the checkout's uncommitted changes
aside with a message you give, and leaves the files as the last commit has
them. Files not yet in git stay where they are.

Stashes, beside it, opens a tab listing the stashes, newest first:

- Pop brings the changes back and deletes the stash.
- Apply brings them back and keeps the stash.
- Drop deletes the stash at once. The notice "Dropped the stash *line*."
  offers Undo, which brings the stash back. A machine running a version
  before v1.0.36 shows Drop..., which asks first and says this cannot be
  undone.

With no stashes, the tab says what a stash is and has Open Changes, where
you stash files.

If the changes conflict with the files now, the conflicts open as they do for
a merge, and a popped stash is kept until you pop or drop it again.

"Stash this file...", in the menu of a row in Changes, stashes only that
file's changes. On a ticked row, when several are ticked, it reads "Stash 3
checked files..." and stashes all of them.

"To branch..." on a stash makes a new branch at the commit the stash was
made on, switches to it, and applies the stash there, where it cannot
conflict with later commits. The stash is deleted once it applies.

## Shelve

The shelf puts changes aside as a named patch that Flockdeck keeps for the
repository, outside it. Unlike a stash, a shelf can hold single hunks and
files not yet in git, and nothing of it is in git.

- Shelve..., at the foot of Changes, shelves the checked files.
- "Shelve this file...", in the menu of a row, shelves that file; on a ticked
  row, when several are ticked, it reads "Shelve 3 checked files...".
- Shelve..., on a hunk of a file's diff, shelves that hunk of what is not
  staged.

Each asks for a name, then saves the shelf and reverts what it holds. A whole
file is shelved as it differs from the last commit, staged and unstaged
changes together. Local history keeps each file first. A file that changed
while it was being shelved, as by a session writing it, is not reverted, and
Flockdeck says "*file* changed while shelving, so it was left as it is."

The Shelf list, under the changed files, has the repository's shelves,
newest first, up to 200. With 200, shelving more says "this repository has
200 shelves; drop some before shelving more", and nothing is taken out. Each
shelf has:

- Unshelve applies the shelf. When it applies cleanly the shelf is deleted.
  Otherwise git merges it three ways and the shelf is kept. A file left in
  conflict is named, with Resolve, which opens it to resolve as for a merge;
  delete the shelf once you are done. When git could not apply the shelf to
  the files as they are, the message says nothing was changed.
- Diff shows the shelf's changes below it.
- Delete deletes the shelf after a question. Its changes are lost, and this
  cannot be undone.

In a project with several repositories, each repository has its own shelf,
and Changes shows the one of the repository picked. A repository's worktrees
share its shelf. Shelving needs an Owner device.

## Ignore files

"Add to .gitignore", in the file tree's menu and on a file in Changes that
is not yet in git, adds a line to the checkout's .gitignore that matches
only that file or folder. The .gitignore is made if there is none, and
local history keeps it as it was. A file git already tracks stays tracked.
If .gitignore has unsaved changes, save them first.

## Patches

"Copy as patch", in the menu of a row in Changes, copies that file's
changes as a patch; on a ticked row, "Copy 3 checked files as a patch"
copies all of them. Files not yet in git are
left out.

"Apply patch from clipboard...", under the commit box, and "Apply patch..."
on a .patch or .diff file in the file tree, first say which files the patch
changes, then apply it when you confirm. A patch applies whole or not at
all, and local history keeps each file first. A patch that makes or changes
a link or a submodule, or that changes a file outside the checkout, in
git's own folder, or through a link, is refused. Applying a patch needs an
Owner device.

## Bisect

Bisect finds the commit that brought in a fault. In the git log, pick a
commit without the fault and choose "Bisect from here as good". The newest
commit counts as bad. Git checks out a commit halfway between, and Changes
shows it with how many commits are left. Test it, then mark it Good, Bad,
or Skip if it cannot be tested. When the first bad commit is found, Changes
names it, with a link to show it. End bisect goes back to where you started.

Commits are only marked by hand here. A bisect started in a terminal with
other words for good and bad is shown, and is marked in the terminal.

## Compare with a branch or commit

"Compare with branch..." is in every menu of a file, beside Local history and
Show git history, and in the search box (Ctrl+P) while the file is open. Pick a
branch, and the file as that branch has it shows on the left, with the working
copy on the right. If the file has unsaved changes, the right side shows them
and says so. Pick another branch above the comparison to compare with that one.

If the branch has no such file, the left side is empty, and a file deleted
from the working copy has an empty right side; the line above the comparison
says which. A file renamed since the branch is found under its old name, and
the line names it. Binary files are not compared.

A Watch device can compare too: it reads the file at the branch and changes
nothing.

## Blame

"Annotate with git blame", in the editor's menu, shows the date and author of
the commit that last changed each line, beside the line numbers. Lines you have
changed and not committed say "Not committed", also before you save. Click an
annotation to open its commit, or use "Show commit" in the menu on a line. The
same menu item, now "Hide annotations", turns them off.

## History of selected lines

Select some lines, or put the caret on one, and choose "Show history for
line 12" or "Show history for lines 12-20" in the editor's menu. It lists the commits that changed those lines,
newest first, up to 100, each with what it did to them. git follows the lines
back as they moved within the file. Uncommitted changes are allowed for: the
tab says where the last commit has the lines when that differs, and which of
them are not committed yet and so have no history. Save the file first; the
item waits for a save while it has unsaved changes. Click a commit's id to
open it.

As with blame, a repository whose own git config names a program to run on
its files is refused, and no program for showing diffs runs. A Watch device
can see a line history too.

## Stage, unstage and revert part of a file

Open a file's diff from Changes. Each hunk of a change that is not staged has
Stage and "Revert...". Each hunk of a staged change has Unstage. When a file
has both, "Not staged" and "Staged" above the diff switch between them.

To act on some lines of a hunk, click the + or - beside each changed line
you want. The hunk's buttons then say how many lines they act on, such as
"Stage 2 lines", and the rest of the hunk stays as it is. Click a line again
to leave it out. Shift and a click picks every line from the last one picked.
From the keyboard, Down and Up go between the lines that can be picked, Space
picks one and Shift+Space picks every line from the last one picked. A
changed diff clears the lines picked. After each Stage, Unstage or Revert,
Flockdeck says what it did and how many hunks are left.

Revert asks first, then throws away the unstaged changes of the hunk, or of
the lines picked. If the file changed after the diff was shown, the hunk is
refused. Look at the diff again.
A file with a merge conflict, a file not yet in git, and a staged rename are
staged or unstaged whole. A Watch device has none of these buttons.

When a checked file is partly staged, Commit commits only its staged parts:
the button reads "Commit staged parts" ("Amend with staged parts" when
amending), with "Commit whole files" beside it. The unstaged changes stay in
the working tree, and other staged files stay staged and out of the commit.
A commit git refuses, as by a failing pre-commit hook, leaves what is staged
as it was. On a machine running a version before v1.0.31, Commit takes the file whole, and
the commit box says "*file* is partly staged, and Commit takes it whole. To
commit only the staged parts, update Flockdeck on *machine*."

On the phone, "Stage hunks" under an open file's diff in Review lists the
changes not staged, each hunk with Stage, and the staged ones, each with
Unstage.

## Revert files

Revert, on a row in Changes, puts the file back as the last commit has it. A
file new since the last commit leaves the index and stays on disk, and a file
not in git is deleted. When several files are ticked, the menu on a ticked row
has "Revert N checked files...", which reverts them all after one question.

Before git changes a file, [Local history](editor.md#local-history) keeps it
as it was, if it is a text file under 1 MB. Open the file's Local history to
get a reverted change back. The same goes for a reverted hunk.

## Pull

Pull brings the branch up to date with the remote branch it tracks. When your
branch has commits the remote does not, as well as missing some of its, Pull
asks whether to merge or rebase:

- Merge adds a commit that joins the two.
- Rebase replays your commits on top of what was pulled, which rewrites them.
- Fetch only updates what you know of the remote and changes nothing here.

The answer is kept for the project while "Remember for this project" is
ticked, and Changes then says "Pull merges here." or "Pull rebases here."
beside Pull. The machine keeps it, so every browser and phone pulls the
same way, and nothing in the repository can set it. "Ask again" forgets it. A
pull that stops for conflicts opens them and shows the merge or rebase card,
to continue or abort.

Unlike the operations above, a pull runs the repository's own hooks, as Commit
does. Every pull is refused in a repository whose own git config names a
filter, a merge driver or a signing program, other than the standard Git LFS
filters.

Fetch, beside Pull, only fetches.

A pull or push that fails says why, with what to do:

- "The remote has commits you do not have. Pull them, then push." Only this
  push offers Pull, then push.
- "Git could not sign in to the remote. Sign in with git in a terminal on the
  machine running Flockdeck, through your credential helper or SSH key, then try again."
- "The remote was not found, or this account cannot see it. Check the
  remote's address in Git settings."
- "The remote could not be reached. Check that machine's network connection, then
  try again."

Flockdeck runs every git command with its messages in English, so these
explanations work whatever language git is set to.

## Push

Push... in Changes, or on the phone's Review screen, opens the Push dialog. It shows the remote branch the push
goes to and the commits it sends, as of the last fetch. For a branch the
remote does not have yet, "Track ... as this branch's upstream" is ticked;
untick it to push without setting the upstream.

After an amend or a rebase of commits that were pushed, the remote branch has
commits your branch no longer has. The dialog then warns that the push
replaces them, lists them, and offers only "Force push with lease". That push
goes through only if the remote branch is still where your last fetch saw
it; if someone pushed since, it is refused, and you can fetch and look before
trying again. A plain force push is never offered.

## The commit box

The message you are writing is kept on the device for each project, checkout
and repository, so it is still there after you go to another worktree and
back, or after the phone reloads the page. Committing or clearing it drops
it. An amend's message is not kept.

When the first line is longer than 72 characters, the box says "The first
line is *n* characters. Git log and most tools show about 72; the rest can go
below a blank line." When a session is working in the checkout, it says
"*session* is working in this checkout. A file being written now would be
committed half done: check the diff, or commit once it stops." A session
that wrote a file you have checked in the last five minutes is named too,
even once it has stopped, as "api wrote src/a.ts 40 s ago. Check the diff to
see that it is finished." Commit still works. Both show on the machine and the phone.

"Undo last commit..." is on the phone's Review too.

## Amend and recent messages

Tick "Amend last commit" under the commit box to replace the last commit
instead of adding one. An empty box fills with the last commit's message.
The ticked files are added to the commit; with none ticked, only the message
changes. If the last commit is already on a remote branch, the box says which:
the amended commit is a new one, so a plain push is refused there, and the
Push dialog offers to replace it with a force push with lease. If another
commit lands first, the amend is refused, so the wrong commit is never
replaced. While amending is not possible, such as during a merge or before
the first commit, "Amend last commit" is off and says why.

"Recent messages" lists the last 20 messages committed in the project, by
their first line. Pick one to put it back in the box. Type in its filter to
narrow the list; Enter takes the first message left.

## Review an agent's branch

Review shows the diff of a worktree's branch against the branch it merges
into, file by file, in a tab named "Review: " and the worktree's folder. A
session's "What it did on its branch" links to it. A session in the project
folder has Review its changes in its menu, when the folder is a repository,
as one in a worktree of its own has Review its branch. The review opens with
the focus on its first change.

Each file shows its name, with the old one for a rename, and the lines added
and removed. A binary file says "A binary file, whose contents are not
shown." in place of lines, and a rename with nothing else changed says
"Renamed, with no other changes." Every file is listed, up to 1000. When the whole diff is larger
than the window reads at once, about 256 KB, the files past that point show
"Too large to show here." with Open it in Compare, which opens the file as the
branch it merges into has it beside the worktree's copy. A committed file
outside the checkout, in a project folder inside a larger repository, opens
in Compare at the two commits. On the phone it opens in one column, as
Compare with branch... does there.

Files that programs write are folded: lockfiles such as package-lock.json,
go.sum or Cargo.lock, minified `.min.js` and `.min.css` files, source maps and
generated protocol buffer code. Each shows its counts and "Generated file, not
shown." with Open it in Compare, and its lines do not count towards the
256 KB, so the files after it show their changes.

Tick "Hide whitespace changes", above the diff, to leave out lines that
differ only in whitespace, as `git diff --ignore-all-space` does. Files
changed only in whitespace are then not listed. While it is ticked, "Undo this change..." and line comments are not
offered; untick it to use them. The device keeps the choice for every review.

Confirm merge, beside the diff, says how many commits and files the merge
takes, lists those commits under "Commits to merge", newest first, and has
the branch's merge card, headed with both branches, such as "Merge fix into
main", or "the checked-out commit" for a detached checkout, with Merge..., Ask for changes and, once merged,
Remove worktree. For a worktree in a worktree set, the card names the set's
other repositories, each merged on its own card. When the merge would
conflict, the merge card also has
"Rebase onto *branch*...", which replays the branch on the branch it merges
into, so the conflicts are resolved in the worktree and the project folder is
not left mid-merge. Its confirmation says that if they conflict, the rebase
stops in the worktree: resolve them in its Changes, then continue the rebase
there. It also has "Ask *session* to resolve them", which queues a
prompt for the session that made the branch: rebase it onto the branch it
merges into, resolve each conflict in its own worktree, run the tests and
commit. The prompt names the conflicting files. A session's Merge... opens
the card too, and Ctrl+Enter (Cmd+Enter on a Mac) there opens the merge
confirmation.

Just before merging, Flockdeck reads the commit the project's branch is on
again, and refuses if it moved since the merge was reviewed, so nothing is
merged into a commit you did not see.

When the project folder blocks a merge, with uncommitted changes, a merge
under way or an untracked file the merge would replace, the card offers
"Show changes in *branch*". It opens the project folder's Changes, where you
commit, stash, or finish or abort the merge.

If "Rebase onto *branch*..." stops on conflicts, the worktree's Changes opens
with its first conflict, and Flockdeck says "The rebase of *worktree* stopped
on *n* conflicts. Resolve them in its Changes, then continue the rebase
there."

If a merge from the card stops on conflicts, the first conflicting file opens
in the conflict editor, and the card lists each file still in conflict with
Open beside it (see [When git stops for
conflicts](#when-git-stops-for-conflicts)), dropping each as it is resolved.
With none left, it says "No conflicts are left: commit the merge to finish
it." and has Commit merge, then "The merge is committed." If the merge ends
elsewhere, it says the merge is no longer under way. Abort merge... asks
"Abort the merge?" and puts the project folder back as it was before the
merge; resolutions made so far are lost. After that, "Ask *session* to
resolve them" names the files the merge stopped on to the branch's session,
which resolves them in its own worktree.

To remove the worktree once it is merged, tick "Remove the worktree and its
branch after merging" in the confirmation, or press Remove worktree... on the
card afterwards. Each project remembers the choice. A worktree with a session
running in it, or with unsaved edits, stays, and Flockdeck says why.

### Merge a worktree set

The merge card of a worktree in a worktree set has Merge all.... It reads
each repository's branch, then asks once, listing each branch with the
branch it merges into and its number of commits. Merge all merges them in
that order, each into its own repository's project folder, and stops at the
first that fails. The card then names the branches merged, the one it
stopped at and why, and those not merged. When that one stopped on
conflicts, the card lists its conflicting files with Open.

When a branch in the set is blocked or would conflict, Merge all says which
and merges nothing. Merge each branch on its own card, where its conflicts
can be resolved. A branch with no commits to merge is left out.

### Discard a branch's work

A worktree that Flockdeck made, whose branch has commits not merged or whose
folder has changes not committed, has Discard work... on its merge card, in
place of Remove... on its row in Worktrees, and on the phone's Review. The
confirmation names the folder and the branch, counts the commits not merged
and the files not committed, says the work is deleted, not merged, and names
the sessions running there, which end first. Discard work first keeps the
files not committed, every one git does not ignore, as a commit that moves no
branch, and the audit log names it as "discard uncommitted work", with where it
is kept, for 30 days, so they can be got back. If they cannot be kept, nothing is discarded. It then deletes the
folder and the branch. A prompt queued for a session that ends is not sent,
and the confirmation says so.

A worktree you made yourself with git is never discarded; remove it with git.
One Flockdeck was creating when it stopped is still Flockdeck's, and discards
as usual.
Discarding needs an Owner device.

### Keys in the diff

Ctrl+F7 and Ctrl+Shift+F7 (Cmd+F7 and Cmd+Shift+F7 on a Mac) go to the next
and previous change, as in the conflict editor, and Alt+Down and Alt+Up go to
the next and previous file. Each move says where it landed, such as
"Change 2 of 5, in a.go." or "File 3 of 4: b.go.", and at the first or last
change it says there are no more that way. Tab stops once at each change, on its first line
number; Down and Up move from line to line, and Enter on a line number starts
a comment there, as a click does. In a file's diff from Changes, on a change
Ctrl+F7 reached, S stages it, U unstages it and R reverts it, asking first as
Revert... does. Each key works only where the change has its button, and the
change names its keys on hover and to a screen reader. The keyboard shortcuts list, F1, has these
keys.

The change and file keys work in one file's diff from Changes too: Alt+Down
and Alt+Up (Option+Down and Option+Up on a Mac) open the next or previous
changed file in the same tab, and a conflicting file opens in the conflict
editor.

Under the branch's commits, "Not committed yet" shows the agent's changes to
tracked files that it has not committed, against the branch's last commit.
They show for reading only: they may change at any moment, so they cannot be
marked viewed, commented on or undone. If the worktree's git settings would
run a program to read its files, such as a filter's clean command, the group
names the setting instead of showing the changes.

### Large reviews

A review of more than 1,500 lines draws each file's name and Viewed box at
once, and a file's lines as it comes near while you scroll. Every file's
name stays in the page, so a screen reader lists them, and the keys between
files and changes draw a file when they reach it. Ctrl+F draws the whole
review first, so the browser's find reads all of it. Changes not yet
committed are drawn the same way. A file of more than 1,000 lines is folded,
saying "A large file: 4,000 lines.", with Show its lines; the change keys and
a comment's link draw it too.

### Viewed files

Tick Viewed on a file once you have read it. The file folds away, and the top
of the diff counts "3 of 8 files viewed". When the agent
changes that file again, it unfolds and reads "Changed since viewed", and the
count says how many have, as "3 of 8 files viewed, 1 changed since it was".
Next changed, beside the count, goes to the next such file, at its Viewed box,
on the machine and in the phone's branch diff.
Marks are kept on this device, at most 500 for a worktree, and go when the
worktree is removed.

### Undo one change

Each change in the branch diff has "Undo this change...". Confirmed, it puts
those lines back as the branch it merges into has them, in the file in the
agent's worktree. The result is an uncommitted change there, which the agent
sees in git status, and local history keeps the file as it was. Commit it in
the worktree or tell the session. While a session is running in the worktree,
Flockdeck asks a second time: the session may still hold the old text and
write it back on its next save, so pausing it first is safer.

The change is refused, and the dialog says why, when:

- the branch has moved on, or the file differs from the diff shown: look at
  the diff again;
- the file has uncommitted changes in the worktree: commit or revert them
  first;
- the lines no longer come out of the file cleanly;
- the change is to a symbolic link or a submodule.

Undoing a change needs an Owner device.

## What a session did on its branch

"What it did on its branch", in a session's menu, opens a tab with the work on
the session's branch that the project folder's branch does not have yet:

- its commits, newest first, the last 20 of them;
- each file it changed, with the lines added and removed;
- how the checks went on the branch's latest commit, or which commit they ran on
  when it is an earlier one.

Click a file's name to open the branch's diff under Review at that file. On
the phone, the Branch screen's files do the same.

Review opens the whole diff under Review, and Merge... opens the merge beside
it. A session in another project switches the window to that project first. A
Watch device sees the summary, but not Review or Merge..., which need an Owner
device.

## Comments for a session

Review the diff the way you would review a colleague's, then hand the comments
to the Claude session working in that worktree. This works in the branch diff
under Review, in a file's diff from Changes, and on the phone's Review screen.

1. Click a line's number to comment on it. To comment on several lines, click
   the first number, then Shift-click the last. On the phone, tap a line's
   number; a comment there covers one line.
2. Type the comment and press Comment, or Ctrl+Enter. Esc cancels. A saved
   comment shows under its lines, with Edit and Delete.
3. The bar above the diff counts the draft comments. Press "Send to" with the
   session's name. When more than one session works in the worktree, choose
   one first.

The session gets every draft of the worktree as one prompt: each file and line,
the lines quoted, then your comment. With more than one, the comments are
numbered, and the session is asked to say by number which it changed, and
why not for the rest. While Claude is starting, working or
asking you something, the comments go to the session's queue, after any
prompt queued there, and Flockdeck types them once Claude waits at its
prompt. It says "Queued for" and the session's name.

Only drafts are sent. A sent comment stays on its lines, marked "Sent to" the
session with the time, and can no longer be edited. Press Resolve once the
session has dealt with it, or Reopen to open it again. The bar above the diff
counts the sent comments still open beside the drafts, and says what the
session is doing with them: it "gets them once it is at its prompt", "is
working on them", "is waiting for you", or "has finished: read its reply,
then resolve each one it dealt with". Open comments on lines changed since
they were written are counted apart, such as "3 open comments are on lines
changed since they were written", with Resolve all 3. When a worktree has as
many comments as Flockdeck keeps, a new draft takes the place of the oldest
resolved one.

Comments are kept by Flockdeck, so the machine and the phone show the same ones, and
closing the window loses none. When a commit only moves the lines you
commented on, such as when an agent adds lines above them, the comment
follows them and is sent with the lines where they are now. When the lines
themselves change or go, the comment is listed above the diff as outdated,
and the prompt says those lines have changed. A draft on a file that is no
longer among the branch's changes is listed as outdated too.

The comments bar has Previous comment and Next comment, and Alt+Shift+Down
and Alt+Shift+Up (Option+Shift+Down and Option+Shift+Up on a Mac) do the same
in the branch's diff. They go in the order the review lists the lines,
outdated comments last, focus the comment, and say where it is, such as
"Comment 2 of 5, on src/a.ts:12.", or that there is no more that way. On the
phone, the file the comment is in opens. Removing the worktree deletes its comments. Comments need an Owner
device.
