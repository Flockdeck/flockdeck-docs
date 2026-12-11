# Release notes for v1.0.10

This release adds comparisons of files and folders, the history of
selected lines, tags, bisect, patches, more git tools, coverage, tests and
scripts for JavaScript, and file tree moves that update imports. It also
closes a security gap in pulling, fixes several ways a file could lose
content, and makes the full IDE work by touch on tablets. Update from
v1.0.9 as usual.

## Security

- A pull that only fast-forwards no longer runs a checkout filter that the
  repository's own git configuration names. It is refused, as a merge or
  rebase pull is.

[Security and encryption](security.md) has more.

## Comparing and history

- [Compare two files](editor.md#comparing-files-and-folders) side by side:
  Select for compare in the file tree's menu, then Compare with it on
  another file. The left file can be changed and saved there. Compare with
  clipboard puts a file beside the text on the clipboard, and two folders
  compare as a list of the files added, removed and changed.
- [Show history for the selected lines](review.md#history-of-selected-lines),
  in the editor's menu, lists each commit that changed them, newest first,
  with what it did to those lines.

## Git

- [Tags](review.md#tags) show beside their commits in the git log. Make a
  lightweight or annotated tag from a commit's menu, and push or delete
  tags from Branches.
- [Pull](review.md#pull) asks whether to merge or rebase when your branch
  and the remote have both moved on. The answer is kept for the project on
  the computer, so every device pulls the same way, and Ask again forgets
  it.
- [Filter the git log](review.md#git-log) by author, message and path, and
  show the git history of a folder from the file tree.
- [Undo last commit](review.md#git-log) takes it off the branch and leaves
  its changes staged, with its message back in the commit box.
- [Compare the working tree](review.md#git-log) with a branch or commit, as
  a list of the files that differ.
- [Stash](review.md#stash) only some files, and apply a stash to a new
  branch made where it was stashed.
- [Add to .gitignore](review.md#ignore-files) from the file tree or Changes.
- [Copy changes as a patch](review.md#patches), and apply a patch from the
  clipboard or a .patch file after seeing which files it changes.
- [Bisect](review.md#bisect) finds the commit that brought in a fault, with
  each commit marked by hand.

## Files

- [Moving or renaming](editor.md#the-file-tree) a file or folder shows the
  language servers' edits, such as imports, first, then saves them and
  makes the move. Drag a row onto a folder, use Move to..., or use Rename
  file... on an editor tab.
- The file tree has Copy, Paste and Duplicate (Ctrl+C, Ctrl+V and Ctrl+D,
  Cmd on a Mac), and New file from a template.

## Tests and running

- [Run configurations](editor.md#run-configurations) lists the checkout's
  package.json scripts, each added with one click.
- The [test runner](editor.md#running-tests) runs node --test and vitest as
  well as go test.
- Coverage, for go test and vitest, marks each line the tests ran, partly
  ran or missed, and lists each package's and file's share of statements
  covered.

## Editor

- [Optimize imports](editor.md#optimize-imports) (Ctrl+Alt+O, or
  Ctrl+Shift+O on a Mac) sorts the file's imports and removes unused ones.
- [Format on save](editor.md#reformat-code), set for each project.
- [Extend selection](editor.md#lines-and-selections) (Alt+Shift+Right, or
  Option+Up on a Mac) steps through the pieces of code the language server
  names.
- [Bookmarks](editor.md#bookmarks) take a mnemonic, a digit or letter
  (Alt+Shift+F2, or Cmd+Option+F2 on a Mac), and a Bookmarks view in the
  dock lists them.

## Phone and touch screens

- The [phone's](phone.md) Review has Push... and Branches..., and says how
  Pull goes in the project.
- On a tablet or other touch screen, everything you tap in the full IDE is
  44 pixels, and a [long press](keys.md#menus) opens the menus on an iPhone
  or iPad too.

## Fixes

- Pasting more than about 1 MB into a terminal no longer drops the
  connection. The terminal says the paste is too large.
- A terminal no longer shows some of its output twice after the connection
  is replaced, and two windows resizing one terminal at once both end with
  its real size.
- Typing in the merge editor's result keeps the file's line endings.
- Merging a session's branch is held back when the project folder has an
  untracked file the branch adds, so an ignored file such as a .env is not
  replaced.
- Replace in files keeps each file it changes in local history.
- A file whose read ends short is not opened for editing, so it cannot be
  saved over the whole file.
- When local history is full, a file saved again and again no longer
  pushes out the two newest versions of other files.
- Removing a worktree names the ignored files it deletes, and deleting a
  branch says how to restore it.
- A full disk is reported as such, and a local history version or audit
  entry written while it was full no longer hides the next one.
- The notice that a session is waiting goes when the session ends, and on
  the phone, what you type while a prompt is being sent stays in the field.
- A window watching a folder of more than 20,000 files, such as
  node_modules, no longer rereads it every second.

## Also

- The Bookmarks view and a folder comparison's file list are each one Tab
  stop, with the arrow keys inside. A line the tests missed has a dashed
  coverage bar, so it isn't told apart by colour alone. Screen readers
  hear each bisect step, the coverage when a run ends, and how many
  commits a git log filter matches.

The full list is in
[the changes file](https://github.com/Flockdeck/flockdeck/blob/main/ide/docs/changes.md).
