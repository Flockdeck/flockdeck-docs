# Release notes for v1.0.9

This release fixes one bug. A file of 64 KiB to 256 KiB could open with
only its first 64 KiB when the machine's answer arrived all at once, and
saving it then would have cut the file short. Reading a file, a side of a
comparison, a download or a local history version now waits for all of it.
Please update from v1.0.8.

If a file of that size looks cut short after an earlier save, its
[local history](editor.md#local-history) has the version from before the
save.

The rest of this page is what v1.0.8 added: a debugger and a test runner
for Go, a three-pane merge editor, interactive rebase, a Push dialog, a
Problems window, live templates and more ways round the code.

## Security

- Continuing a rebase, cherry-pick or revert no longer runs a command or
  merge strategy that something in the repository wrote into git's own
  files. It is refused, naming what was found, and Abort still works.
  Continue on a rebase came in v1.0.7.
- Reverting a hunk, picked lines or a whole file, and taking yours or
  theirs in a conflict, no longer run a checkout filter that the
  repository's own git configuration names.
- Every language server answer, completion and hover included, is
  size-checked before it is read.

[Security and encryption](security.md) has more.

## Debugging and tests

- [A debugger for Go](editor.md#debugging-go). A run configuration whose
  command is `go run` or `go test` has Debug beside Run, which runs it under
  Delve (`dlv`, installed separately). Set breakpoints in the gutter or with
  Ctrl+F8, then step, continue, pause, and read the call stack, variables
  and watches.
- Breakpoints can have a condition, a hit count, or a log message that
  writes to the debug terminal instead of stopping. Run to cursor and
  Evaluate work while the program is stopped.
- [A test runner for Go](editor.md#running-go-tests) shows each package,
  test and subtest with its result, time and output. Rerun everything, the
  test chosen or the failed ones, and run or debug one test from the mark
  beside `func TestX`.

## Git

- [Conflicts](review.md#when-git-stops-for-conflicts) open in a merge
  editor: yours, the result and theirs side by side, with buttons in the
  gutter to take a side or both.
- [Interactive rebase](review.md#interactive-rebase) from the git log
  reorders, rewords, squashes, fixes up or drops your commits. Commits
  already pushed are rewritten only after a second question.
- [Push...](review.md#push) shows what a push sends and where. After an
  amend or a rebase of pushed commits, it offers only a force push with
  lease, which is refused if the remote moved.
- Revert a commit, reset the branch to a commit, show a file as a commit
  had it, and [stage or revert single lines](review.md#stage-unstage-and-revert-part-of-a-file).

## Editor

- [Go to implementations, type definition, call and type
  hierarchies](language-servers.md#going-round-the-code), and quick
  documentation.
- The [Problems window](language-servers.md#problems) (Alt+6) lists every
  problem the language servers report, and F2 and Shift+F2 move between
  them in the editor.
- [Live templates](editor.md#live-templates): type an abbreviation and press
  Tab. Go and TypeScript have built-in ones, and you can add your own in
  Settings.
- Shift twice also finds settings and symbols.

## Also

- Every new view works from the keyboard, and screen readers hear where the
  debugger stopped, test results and each conflict taken.

The full list is in
[the changes file](https://github.com/Flockdeck/flockdeck/blob/main/ide/docs/changes.md).
