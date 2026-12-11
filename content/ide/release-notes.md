# Release notes for v1.0.11

This release forecasts conflicts between worktrees, gives each branch its
place in the merge order, shows where a merge would conflict before you make
it, and lets you rebase a worktree or remove it with its branch, from the
computer or the phone. Search and Replace in files take
a file mask. It also fixes git in less common repositories, and settings
shared between versions. Update from v1.0.10 as usual.

## Worktrees

- [Worktrees](first-run.md) forecasts conflicts. When git predicts that a
  worktree's work will not merge cleanly with another's, or with the project
  folder's branch, its row says which and in how many files. So does each
  session working there, and the status bar counts the predicted conflicts.
- Each worktree says how many commits its branch is behind the project's,
  and is marked stale at 20 or more. Rebase onto the project's branch
  replays its commits on top. With a session running in the worktree, it
  asks a second time.
- The Merge column says whether each branch merges cleanly now, and which
  other branches would need a rebase once it lands. Worktrees names the
  branches that can land first without breaking another.
- Removing a merged worktree deletes its branch in the same step, and the
  dialog still names the ignored files that go with it. Remove, keep branch
  leaves the branch.
- Before a merge, the merge card lists where it would conflict: each
  region's file and line, with what each branch has there.
- The merge card, on the computer and the phone, counts the checks that
  passed, failed, are running and have not run, and says when they ran on
  an earlier commit than the one to merge.

## Search

- [Search and Replace in files](editor.md#replace-in-files) take a file
  mask: globs separated by commas, such as `*.go, !vendor/`, where `!`
  leaves files out. Each project keeps its mask.

## Phone

- The [phone's](phone.md) Review shows each worktree's state, how far it is
  behind, and how it merges. It can rebase a worktree, remove it, make a new
  one and prune stale entries, with the same confirmations as the computer.
- A session row on the phone says when its worktree is predicted to
  conflict.

## Fixes

- A rebase started from Flockdeck moves only the branch rebased, even where
  the repository sets rebase.updateRefs. It is refused while the checkout
  has uncommitted changes, even where rebase.autoStash is set.
- In a repository of SHA-256 objects, blame shows its commits, and the first
  commit and diffs before it open.
- On Windows, a file whose path is longer than 260 characters shows in
  Changes and can be committed. A rename that changes only the case of a
  name can be committed on Windows and macOS.
- A submodule that both sides of a merge moved to different commits can be
  [resolved in the window](review.md#when-git-stops-for-conflicts), by
  keeping your commit or theirs.
- A file whose name is not UTF-8 is refused with a message, instead of an
  action reaching a different file.
- A commit made during a bisect takes only the files chosen.
- Staging, unstaging or reverting tens of thousands of files at once no
  longer keeps the host busy for seconds.
- A key typed in a file's tab just after an edit to the file in another
  view is kept, and a file moved or renamed while open keeps its caret and
  undo history.
- Replace in files with a pattern such as `\bx*` replaces every match the
  preview listed.
- Settings saved by a newer version are kept when an older one opens them.
- [Settings refuses](keys.md) an app shortcut that an editor key already
  has, since inside a file the editor's key comes first.
- TODO keeps up while a session writes files without pause.
- With several sessions waiting, answering the one the notice names brings
  back a notice for one still waiting.
- File, folder, branch, remote and worktree names, commit subjects and
  authors show control and direction characters spelled out everywhere in
  the window, so a name cannot read as another.
- With the project folder on no branch, Worktrees says a worktree is behind,
  or conflicts with, "the project folder's commit".
- The bisect card's buttons wait for a mark to finish, so a second press of
  Good or Bad on a slow connection no longer marks the next commit too.
- The git log keeps to its filter when Load more was pressed just before the
  filter changed.
- Stash this file... names the file in its dialog.
- A comparison with a branch is read again when a commit moves that branch.

The full list is in
[the changes file](https://github.com/Flockdeck/flockdeck/blob/main/ide/docs/changes.md).
