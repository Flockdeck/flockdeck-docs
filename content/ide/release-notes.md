# Release notes for v1.0.5

This release adds editor, review and git features, local history, and the
desktops on your account in Settings. It updates v1.0.3 as usual. v1.0.4 was
tagged but never released.

If a v1.0.3 host is still running when you update, quit it and open Flockdeck
again. The window now opens only a host that proves it holds the token.

## Editing

- More than one caret: Alt+click adds one, and Alt+J selects the word, then
  each next occurrence. See [several carets](editor.md#several-carets).
- [Folding](editor.md#folding), with markers beside the line numbers, Ctrl+-
  and Ctrl+=.
- [Reformat code](editor.md#reformat-code) (Ctrl+Alt+L) through the language
  server.
- Python, through basedpyright (`pip install basedpyright`). It uses the Python
  on your PATH, never one inside the project.
- [Replace in files](editor.md#replace-in-files) (Ctrl+Shift+H), with a preview
  of every change.
- [Right-click menus](keys.md#menus) everywhere in the app, also from the Menu
  key or Shift+F10.

## Review and git

- [Comment on lines of a diff](review.md#comments-for-a-session), and send the
  comments to the session working in that worktree.
- [Git log](review.md#history) for a checkout, a branch or a file, with each
  commit's files and diffs.
- [Annotate with git blame](review.md#blame) in the editor.
- [Stage, unstage and revert](review.md#stage-unstage-and-revert-part-of-a-file)
  single hunks of a diff.

## Local history

Flockdeck keeps earlier versions of the text files in your open projects: when
you save, when a session edits a file, when git changes it, and when it changes
on disk. "Local history" on a file or folder lists them, compares any one with
the file as it is now, and restores it. Settings, "Appearance, keys, terminal",
sets how long they are kept. See [local history](editor.md#local-history).

## Remote access

- Settings, "Remote and account", lists the
  [desktops on your account](pairing.md#desktops-on-your-account), each with
  Remove, and makes join codes for adding another computer.
- `flockdeck remote desktops` and `flockdeck remote remove` do the same from a
  terminal.
- Pair by email and single sign-on are gone.

## Security

This release also fixes problems found in review of the features above, before
they shipped. Text sent to a session can no longer press keys through a quoted
comment, blame no longer runs a repository's own text filters, and join codes
and desktop removal now work only at a computer on the account. The full list
is in [the changes file](https://github.com/Flockdeck/flockdeck/blob/main/ide/docs/changes.md).

## Also

Many fixes to sessions, terminals, files, search, worktrees and the phone.

Support for the app before Flockdeck 1.0 is gone: the first run no longer
imports its projects or relay account, and the installers no longer handle its
files.
