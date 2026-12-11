# Release notes for v1.0.11

This release forecasts conflicts between worktrees, gives each branch its
place in the merge order, shows where a merge would conflict before you make
it, and lets you rebase a worktree or remove it with its branch, from the
computer or the phone. Reviewing an agent's branch gains viewed marks, undoing
one change, and comments that stay once sent, and a session's menu shows what
it did on its branch. Search and Replace in files take a file mask. It also
fixes git in SHA-256 repositories and on long Windows paths, and keeps
settings saved by a newer version. Update from v1.0.10 as usual.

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
  dialog still names the ignored files that go with it. "Remove, keep
  branch" leaves the branch.
- Before a merge, the merge card lists where it would conflict: each
  region's file and line, with what each branch has there.
- The merge card, on the computer and the phone, counts the checks that
  passed, failed, are running and have not run, and says when they ran on
  an earlier commit than the one to merge.

## Review

- In [an agent's branch diff](review.md#review-an-agents-branch), tick Viewed
  on a file once you have read it. It folds away, the diff counts the files
  viewed, and the mark lasts on this device until the agent changes the file
  again.
- "Undo this change..." on a change in the branch diff puts those lines back
  in the agent's worktree as an uncommitted change the agent sees. With a
  session running there, it asks a second time.
- [Review comments](review.md#comments-for-a-session) sent to a session stay
  on their lines, saying which session they went to and when, and can be
  resolved or reopened. Only drafts are sent.
- ["What it did on its branch"](review.md#what-a-session-did-on-its-branch),
  in a session's menu, shows the session's commits, each file it changed with
  the lines added and removed, and how the checks went, with the branch diff
  and the merge a step away. A Watch device can see it too.
- The branch diff shows the agent's work not committed yet in its own group,
  for reading. A large diff lists every file with its counts, and a file too
  large to show opens in Compare.

## Search

- [Search and Replace in files](editor.md#replace-in-files) take a file
  mask: globs separated by commas, such as `*.go, !vendor/`, where `!`
  leaves files out. So does the search in the phone's Files. Each project
  keeps its mask.

## Phone

- The [phone's](phone.md) Review shows each worktree's state, how far it is
  behind, how it merges, and which branches can land first. It can rebase a
  worktree, remove it, make a new one and prune stale entries, with the same
  confirmations as the computer.
- A session row on the phone says when its worktree is predicted to
  conflict, and Branch beside it shows what the session did on its branch.
- Show the diff, under a merge card on Review, opens the branch's diff as the
  computer has it, with viewed marks, comments and undo. Its Viewed and Undo
  buttons are a finger's size, and long names wrap.
- A conflicted file on Review has Resolve conflict, to keep yours, theirs or
  both for each block. A merge, cherry-pick, revert or rebase under way shows
  with Abort and, for a rebase, Continue.
- A file in Files has Compare with branch..., beside its local and git
  history.
- With no project open, the phone's Start opens a folder.

## Sessions and helpers

- Sessions and helpers that were running when Flockdeck updated or restarted
  start again once it is back, one at a time and in the permission mode they
  were last in. This works from the next restart after installing v1.0.11.
  Stop every session and quit still stops them for good.
- Helpers no longer stop at Claude Code's question about trusting a folder.
  Attached images are kept in the project's own checkout, under
  `.flockdeck/attachments`, which git ignores.
- A session held at a question from Claude before it starts says it is
  waiting on a startup prompt, not starting.

## Keys

- [Shortcut changes](keys.md) are kept separately for a Mac and for Windows
  and Linux. Reformat code on a Mac is Ctrl+Shift+L.

## Faster

- The phone downloads a third less when it starts.
- A burst of file changes, a session's state change or a keystroke redraws
  only what changed, and typing a commit message stays quick with thousands
  of changed files.
- A minimised window stops polling.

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
  authors, and each side of a conflict region show control and direction
  characters spelled out everywhere in the window, so a name cannot read as
  another.
- With the project folder on no branch, Worktrees says a worktree is behind,
  or conflicts with, "the project folder's commit".
- The bisect card's buttons wait for a mark to finish, so a second press of
  Good or Bad on a slow connection no longer marks the next commit too.
- The git log keeps to its filter when Load more was pressed just before the
  filter changed.
- Stash this file... names the file in its dialog.
- A comparison with a branch is read again when a commit moves that branch.
- The branch pick in the git log and the comparisons lists a branch made or
  deleted while it is open.
- A name that git could read as two things, such as a branch named like a
  commit's short id, or a tag and a branch with one name, is refused with
  both readings named, instead of acting on whichever git takes first.
- Merging or rebasing onto a branch takes the branch even where a tag has
  its name, and a remote branch can be checked out when a tag shares its
  name.
- Copy refuses a folder that holds Flockdeck's state folder, also when a
  link leads to it, as Rename does.
- Continuing a rebase whose todo list is larger than 16 MB is refused, with
  a message to finish it in a terminal, so the whole list is always
  checked.
- A window with many busy sessions asks the host for less: views of the
  same merge or checks share one read, a burst of git changes is read again
  once rather than once per change, and a merge card scrolled out of view
  waits until it is shown.
- The dialog for pruning stale worktrees spells out control and direction
  characters in the folder names it lists.
- A commit's short id has the same length everywhere, so the merge card and
  its checks name a commit as the git log does.
- The phone's Review counts the project's checks as the computer does, by
  check rather than by run.

## Accessibility

- When a confirmation's action removes the button that opened it, as
  removing a worktree or pruning does, the focus goes to the nearest control
  still there instead of the top of the page.
- Removing, making and pruning worktrees, and resolving or reopening a
  comment, say so when done, which a screen reader reads out.

The full list is in
[the changes file](https://github.com/Flockdeck/flockdeck/blob/main/ide/docs/changes.md).
