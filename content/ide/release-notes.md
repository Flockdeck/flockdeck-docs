# Release notes for v1.0.7

This release adds branch and stash actions, rename with a preview,
refactorings and signature help, more of the editor's JetBrains keys and a
better phone. It also closes security gaps in merging, committing and phone
notifications. Update from v1.0.6 as usual.

## Security

- Merging, and the new branch, stash, cherry-pick and rebase actions, no
  longer run a checkout filter, merge driver or signing program that the
  repository's own git configuration names. Commit and Amend no longer run a
  signing program named there. Each is refused with the setting named, and
  the same programs in your own global configuration are still used.
- A watching device can no longer stop the notifications your other devices
  get, by saying it has a session on screen.
- A language server's answer to rename, a quick fix, signature help or inlay
  hints is size-checked before it is read.

[Security and encryption](security.md) has more.

## Branches and stash

- The branch name at the foot of Changes opens [Branches](review.md#branches):
  check out a local or remote branch, start a new branch, merge a branch in,
  rebase onto it, rename it or delete it. An unmerged branch is deleted only
  after a second question.
- The git log's commit menu can start a branch at a commit or cherry-pick it.
- [Stash](review.md#stash)... in Changes puts your changes aside with a
  message, and the Stashes tab pops, applies or drops them.
- A merge, rebase or cherry-pick that
  [stops for conflicts](review.md#when-git-stops-for-conflicts) opens the
  conflict tabs, and the card in Changes continues or aborts it.
- Local history keeps a copy of every file these actions may write over.

## Editor

- [Rename](language-servers.md#rename) (Shift+F6) shows every file and line
  it will change first, then saves them, so local history keeps each earlier
  version.
- Alt+Enter (Ctrl+Enter or Option+Enter on a Mac) offers the language
  server's refactorings and Organize imports as well as
  [quick fixes](language-servers.md#quick-fixes-signatures-and-inlay-hints).
  Signature help shows a call's parameters as you type, and inlay hints can
  be turned on under Settings, Editor.
- [Ctrl+D duplicates](editor.md#lines-and-selections) the line or selection,
  Alt+Shift+Up and Down move the line, and Alt+Shift+Right and Left extend
  and shrink the selection.
- [Sticky lines](editor.md#sticky-lines-and-the-breadcrumb) keep the start
  of the blocks you are in at the top, and each name in the breadcrumb goes
  to its declaration.
- Moving the caret in a large file is several times quicker.

## Phone and remote

- The window that typed into a terminal last
  [sets its size](phone.md#one-terminal-in-two-windows). Opening a session
  on the phone no longer resizes it on the desktop.
- Each paired machine has its own
  [notifications](phone.md#notifications). A tap opens the machine that sent
  it, and they clear once nothing there waits. None is sent for a session
  you have on screen.
- The [phone's terminal](phone.md#the-terminal) can select and copy text,
  find, rename and end a session, and has Ctrl, Backspace and New line keys.
- A phone that cannot reach its machine can choose another machine or
  forget it, and reconnects at once after waking or changing network.

## Also

- The file tree, Structure and the session list are each one Tab stop, with
  the arrow keys inside, and screen readers hear the trees as trees.
- A tool window's shortcut moves the focus into it, and pressed again puts
  the focus back.

The full list is in
[the changes file](https://github.com/Flockdeck/flockdeck/blob/main/ide/docs/changes.md).
