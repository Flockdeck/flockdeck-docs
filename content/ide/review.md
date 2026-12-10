# Git and review

Changes (Alt+3) lists the uncommitted files of the open checkout, with the
commit box and Fetch, Pull and Push. Review shows a worktree's checks, its
diff against the branch it merges into, and the merge. This page covers
reading history, staging parts of a file, and sending review comments to a
session.

## History

History, next to Review in Changes, lists the commits of the open checkout.
"Show history" in a worktree's menu lists that worktree's commits. For one
file, "Show history" is in the editor's menu, the file's tab menu, the file
tree and the menu of a row in Changes. A file's history follows it through
renames.

Branch, above the commits, picks whose commits to list: "This checkout", or
one of the project's local branches, most recently used first. A branch's log
opens as its own tab, named after the branch. A file's history keeps to that
file on the branch you pick. A Watch device can pick a branch too.

Each row has the commit's subject, author, date and short id. Load more shows
the next 100 commits. The menu on a row has Show commit, Copy commit id, and
for a file's history, Show diff of this file and Compare with the working copy.

A commit opens in a tab with its author, date, message and the files it
changed. Click a file for the diff of that commit, or "Compare with working
copy" beside it for the file at that commit next to the working copy.

## Compare with a branch or commit

"Compare with branch..." is in every menu of a file, beside Local history and
Show history, and in the search box (Ctrl+P) while the file is open. Pick a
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

## Stage, unstage and revert part of a file

Open a file's diff from Changes. Each hunk of a change that is not staged has
Stage and "Revert...". Each hunk of a staged change has Unstage. When a file
has both, "Not staged" and "Staged" above the diff switch between them.

Revert asks first: the hunk's unstaged changes are lost. If the file changed
after the diff was shown, the hunk is refused. Look at the diff again. A file
with a merge conflict, a file not yet in git, and a staged rename are staged or
unstaged whole. A Watch device sees the buttons but cannot use them.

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
the lines quoted, then your comment. The drafts are then deleted. Sending waits
while the session is starting, or asking you something: answer it first.

Drafts are kept by the host, so the desk and the phone show the same ones, and
closing the window loses none. When lines change after you comment on them,
the comment is listed above the diff as outdated, and the prompt says those
lines have changed. Removing the worktree deletes its drafts. Comments need an
Owner device.
