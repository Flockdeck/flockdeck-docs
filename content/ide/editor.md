# Editing

Click a file in the tree, or find it with Ctrl+P, to open it in a tab. Errors,
hover, go to definition and the other code features come from
[language servers](language-servers.md). [Keys](keys.md) lists every key.

Search ranks a file whose name has the letters you type first, then one whose
words start with them, so `ctrl` finds `controller.ts` and `fb` finds
`FooBar.ts`. Among files that match as well, those you opened last in the
checkout come first. With nothing typed, Search lists those files before the
other open tabs.

Search also has git's actions on the checkout git works on: Commit, Push,
Pull, Fetch, stashing, Undo last commit, Branches, the log and Review. Other
words find them too: save for Commit, update or sync for Pull and Fetch,
history for the log and switch for Branches. Commit opens Changes at the
message, where Ctrl+Enter (Cmd+Enter on a Mac) commits. An action that cannot
run now is listed dimmed, with why, such as "Only an Owner device can do
this" or "No changes to commit"; choosing it says why. The last 20 actions
you chose come first among those that match, and lead the list when nothing
is typed.

## Arranging panes

Files, Sessions, Changes, Review, Structure, Team, the terminal, Problems,
Tests, Debug, Search, Replace in files, Settings, Worktrees and Run
configurations are panes. Each can sit at the left, the right or the
bottom of the window, in the editor as a tab, or float over the window.

- Drag a pane by its head. While you drag, the place it would land is
  highlighted: the top or bottom half of the left or right side, the left
  or right half of the bottom, or the editor. Esc cancels the drag.
- Two panes in the same side or the bottom share it, one above the other
  at a side and side by side at the bottom. Drag the line between them to
  change their shares, and the area's edge to change its size.
  Double-click either to go back to the default.
- Each pane's head has Options (⋮), with Move to for each place, including
  Float, then Hide and Reset layout. The same moves are in Search, such as
  "Move Terminal to Bottom right".
- A floating pane moves by its head and resizes from its lower right
  corner. From the keyboard, choose Move or Resize in its Options: the
  arrow keys move or size it 10 pixels at a time, 50 with Shift, Enter
  keeps the new place and Esc puts it back. A screen reader hears the
  place or size at each step.

A pane keeps what it shows when it moves: a terminal keeps its output, and
lists keep their scroll position. Its stripe button and key open it
wherever it is, with the focus in it. The button follows the pane: a pane
at the right has its button in a stripe at the right edge of the window,
and one at the bottom has its button at the foot of the stripe on that
side.

Search opens as a popup with Ctrl+P or Shift twice. As a pane, from its
stripe button or Move to, it stays open after you pick a result and keeps
what you typed. Replace in files opens in its pane wherever that is, with
the search it was opened from.

Each device keeps its own layout, which is there the next time Flockdeck
opens. Reset layout, in a pane's Options, in Search, and in Settings under
General, puts every pane back where it started and says "The panes are back
where they started", with Undo, which puts them back as they were. The phone keeps its own
layout.

## The file tree

The menu on a file or folder in the tree has New file, New file from a
template, New folder, Copy, Paste, Duplicate, Rename and Delete. On a row,
Ctrl+C copies, Ctrl+V pastes into its folder and Ctrl+D duplicates it (Cmd
on a Mac), F2 renames and Delete deletes. A copy whose name is taken is
named like "a copy.txt". Copying leaves out git's own folders, and is
refused for a link, or a folder that holds one.

Drag a row onto a folder, or onto a file in it, to move it there. On a touch
screen, where rows are not dragged, use Move to... in the row's menu and type
the folder as a path from the top of the project, "/" being the top. Renaming
or moving a file or folder asks the language servers what else has to
change, such as imports. When there is something, a preview lists each
file and line, as for a rename, and nothing changes until you choose Move.
Those files are saved first, then the move is made. A file with unsaved
edits cannot be moved until they are saved.

"Rename file..." on an editor tab's menu renames that file in its folder the
same way, and the tab follows it.

Select in Files (Alt+F1, or Cmd+Option+F1 on a Mac) shows the file on screen
in the tree, with its folders opened and its row selected. It is also in the
editor's menu, the file tab's menu and Search.

## Tabs and splits

A tab's menu has Close, Close others, Close all, Close tabs to the right and
Close unmodified tabs. Closing several tabs asks once about those with
unsaved changes. Pin tab keeps a tab at the front of its group, without a
close button, and the Close items leave it open; Unpin tab undoes it. New
tabs open after the pinned ones, and pins are kept with the layout.

Reopen closed tab, on a tab's menu, brings back the tab closed last and names
it. Search lists the last five closed tabs as Reopen and the tab's name, also
with no tab open.

Split right, or Ctrl+\\ (Cmd+\\ on a Mac), moves a tab into a new group
beside its own. Move to the group on the left, or on the right, moves it into
the group beside it. Unsplit puts the tabs of a group into the group beside
it, and Unsplit all, with three groups, makes one. Search lists the same items for the tab on screen.

When a group has more tabs than fit, the mouse wheel scrolls its tab strip,
and the button at the end of the strip lists every tab in the group.

Copy reference, in the editor's menu and in Search, copies the file's path
and the caret's line, such as `src/app.ts:12`, or the lines selected, such
as `src/app.ts:3-5`. Copy path, in the editor's menu, the file tab's menu
and Search, copies the path.

New file from a template starts a Go file with its package named for the
folder, a Go test file, a TypeScript module, or one of your
[live templates](#live-templates).

[Local history](#local-history) keeps every file of a folder that is moved,
copied or deleted, so you can put each one back. Deleting a file keeps it in
local history if it is text under 1 MB, and the notice offers Undo, which
writes it back. Deleting a folder keeps each text file under 1 MB in it, and
the notice opens the folder's local history.

## When a file changes on disk

When an open file changes on disk while it has unsaved edits, its tab says
"Changed on disk", with Compare, Merge, Copy my text, Keep yours and Use
disk version. The same notice shows on the phone.

- Use disk version replaces your text with the file on disk, and says "Your
  unsaved text was replaced by the disk version", with Undo, which puts your
  text back as unsaved edits.
- Merge merges the two from the text as you opened it. Changes to different
  lines are both kept, and the result stays unsaved, with "Merged your
  unsaved text with the disk version. Check it, then save" and Undo. Where
  both changed the same lines differently, the tab shows the merge view git
  conflicts use, with "your unsaved text", "As you opened it" and "the file on
  disk";
  on the phone, its list of blocks. Done gives the file back to the editor
  once no conflict markers are left, and Cancel merge puts your unsaved text
  back. Until then, saving says "Finish the merge first: Done takes you back
  to the file." When the two are too different, or either already holds
  conflict markers, Merge says to compare them instead.

When a session renames an open file, with `mv` or `git mv`, and nothing in
it is unsaved, the tab follows it to the new path with its caret and undo.
With unsaved edits, the tab says "Moved on disk" and "The file was moved to
*path* while you had unsaved edits.", with Follow it there, which opens the
file at its new path with your edits still unsaved over it. A file deleted
in one change and another with the same text within 3 seconds counts as a
rename.

## Scratch files

Scratch files are notes and snippets that belong to the project but not to
its folder. Flockdeck keeps them in its own data folder, out of git and out
of the file tree, and they are there after a restart.

New scratch file..., in Search or in the menu of Scratches at the foot of
Files, asks for a language, or plain text, and an optional name. The file is
named for its language, such as `scratch.go`, then `scratch 2.go`, and opens
in a tab.

Scratches lists them. Click one to open it, press F2 or choose Rename... to
rename it, and press Delete or choose Delete to delete it after a question.
The breadcrumb shows a scratch file under Scratches.

A scratch file opens in the full editor, with syntax colouring, live
templates and the rest. Language servers that read single files, such as
the TypeScript and Python servers, give errors, completion and hover there
too. Scratch files are kept for Owner devices; a Watch device can neither list
nor read them.

## Comparing files and folders

To compare two files, choose Select for compare in the tree's menu on one,
then "Compare with" and its name on the other. They open side by side, the
one picked first on the left, with any unsaved changes. You can change the
file on the left there, as in its own tab: Save or Ctrl+S saves it, and
local history keeps it. The right side is read only; Open above it opens
that file in its own tab.

"Compare with clipboard", in the tree's menu on a file and in the editor's
menu, puts the file beside the text on the clipboard, which is read only.
The browser may ask
whether the page can read the clipboard. The clipboard's text is kept only
while the window is open, and at most 5 MB of it.

Folders compare the same way. The comparison lists, folder by folder, each
file that one folder has and the other does not, and each file in both whose
contents differ. Click a changed file to open it beside its namesake, or an
added or removed one to open it. From the keyboard, the list is one Tab
stop: Up and Down move through the files, and Enter opens one. Git's own folders are left out. Links are
left out and counted. Each folder can hold up to 10000 files. Files of the
same size are read to tell them apart, up to 256 MB in all, and any after
that are listed as "Same size, not compared". At most 5000 files are
listed, and the comparison says when some are left out. Comparing folders
needs an Owner device.

A comparison closes when either side is moved or deleted. When the right
file goes and the left one has unsaved changes, the left file stays open in
its own tab.

## Several carets

- Alt+click adds a caret.
- Alt+Shift+drag, or a drag with the middle mouse button, selects a column.
- Alt+G selects the word at the caret, then adds each next occurrence of it.
  Alt+Shift+G takes the newest one out again.
- Ctrl+Alt+Shift+G selects every occurrence.

With text selected, the status bar shows how many characters and lines, as
"Ln 4, Col 7 (12 chars, 2 lines)", and with more than one caret, how many
carets.

Alt+J still goes to the next session that needs you, from the editor too.

## Folding

Click the marker beside a line number to fold or unfold a block. From the
keyboard, Ctrl+- folds the block the caret is in and Ctrl+= unfolds it. With
Shift they fold and unfold every block. Where the language server says which
lines fold, its blocks are used, and the syntax gives the rest.

To hide the markers, turn off "Fold markers beside the line numbers" in
Settings, Editor.

## Sticky lines and the breadcrumb

While you scroll through a function, class or other block, its first line
stays at the top of the editor, up to the three innermost. Click one to go to
it. Turn them off with "Sticky lines" in Settings, Editor.

Above the editor, the breadcrumb shows the file's path, then the functions and
types the caret is in. Click one to go to its name.

## Lines and selections

- Ctrl+D (Cmd+D on a Mac) duplicates the selection, or the caret's line when
  nothing is selected.
- Alt+Shift+Up and Down (Option+Shift on a Mac) move the caret's line, or the
  selected lines.
- Alt+Shift+Right (Option+Up on a Mac) extends the selection to the next
  larger piece of code, as the file's language server sees it. Without a
  server, or with several carets, it is the word, then what the brackets
  around it hold, then the brackets too, and on out to the whole file.
  Alt+Shift+Left (Option+Down) goes back a step.
- Ctrl+/ (Cmd+/ on a Mac) comments the caret's line, or the selected lines,
  with the language's line comment, and uncomments them when they all are
  comments. Ctrl+Shift+/ (Cmd+Option+/ on a Mac) puts a block comment, such
  as `/* */`, round the selection, or takes it away.
- Ctrl+Shift+J (Ctrl+Shift+J on a Mac too) joins the next line onto the
  caret's line, or makes the selected lines one. In a browser tab on Windows
  or Linux, the browser keeps Ctrl+Shift+J for its console, so use Join lines
  in the editor's right-click menu there. The desktop app gets the key. The spaces at the join become
  one space, or none after an opening bracket and before a closing bracket, a
  dot, a comma or a semicolon. When both lines are line comments, the second
  one's `//` or `#` goes.
- Ctrl+Shift+U (Cmd+Shift+U on a Mac) puts the selection in upper case, or in
  lower case when it is all upper case already. With nothing selected, it
  takes the word at the caret and leaves it selected, so a second press turns
  it back.
- Comment or uncomment, Join lines and Toggle case are also in the editor's
  right-click menu.
- Ctrl+Shift+V (Cmd+Shift+V on a Mac) is Paste from history. It lists the
  last 20 texts you copied or cut in the editor, newest first, and pastes the
  one you choose. Flockdeck keeps them in the window's memory only, never on
  disk, so they are gone when the window closes or reloads.

## Go to line

Type a colon and a line number in Search, such as `:120`, then Enter, to go
to that line of the file on screen. Clicking the line and column in the
status bar, or "Go to line" in Search, opens Search with the colon typed.
In the desktop app, Ctrl+G (Cmd+L on a Mac) does the same.

Two open files with the same name show their folders in their tabs, and
every file tab shows its path on hover.

## Back, Forward and recent places

Going to a definition, a search result, a symbol, a TODO item or any other
place in a file is a jump. Back (Alt+-, or Cmd+[ on a Mac) returns the caret
to where it was before the jump, in the file and on the line it was on, and
Forward (Alt+=, or Cmd+] on a Mac) goes the other way. Moving the caret within
a line is not a jump.

Recent files (Ctrl+E) lists the files you opened last, newest first, without
the one on screen, so Enter goes back to the file before it. Recent locations
(Ctrl+Shift+E) lists the places the caret jumped from and to, with the text of
each line in a file the editor has open. Type in either list to filter it.

## Bookmarks

Ctrl+F2 bookmarks the line the caret is on, and pressed again on that line,
takes the bookmark off. Bookmarks (Ctrl+Shift+F2) lists them, with a filter;
pick one to go to its line. "Delete all bookmarks" is in Search (Ctrl+P).

Alt+Shift+F2 (Cmd+Option+F2 on a Mac) bookmarks the line with a mnemonic: a
digit or letter of your choice, which only that bookmark has. In Bookmarks,
type the mnemonic and press Enter to go to it.

A bookmarked line has a mark beside its number, or its mnemonic. As you edit
the file, the bookmark moves with its line. Bookmarks and the recent lists
are kept by project, in this browser.

The Bookmarks view in the dock, on the tool window bar beside TODO, lists
every bookmark by file and line, with the text of the line when the file is
open. Click one to go to it, or Remove to take it off. From the keyboard,
the view is one Tab stop: Up and Down move, Enter goes to a bookmark and
Delete removes it.

## Structure and Go to symbol

The Structure tool window (Alt+7, or Cmd+Shift+7 on a Mac) lists the open
file's classes, functions and other symbols as a tree, from the file's
[language server](language-servers.md).
The symbol the caret is in is marked, and the mark moves with the caret. Up and
Down move between symbols, Right and Left open and close one, and Enter or a
click goes to it. Type in the box above the tree to list only the symbols whose
names contain the text.

Go to symbol (Alt+Shift+N) searches every symbol in the checkout by name and
opens the file at the one you pick. It is the Symbols filter of the search box.

## Reformat code

Ctrl+Alt+L (Ctrl+Shift+L on a Mac), or "Reformat code" in the editor's menu, formats the selection, or
the whole file when nothing is selected. The language server does the
formatting, so a file with no server has no "Reformat code". Some servers
format only whole files: clear the selection first. The changes are one edit,
which one undo takes back, and the file is left unsaved.

To format every file as you save it, turn on "Reformat files with the
language server when they are saved" in Settings, This project. It is kept for
each project, on the machine, so every device saves the same way. Saving a
changed file then formats it first. When its server cannot format it, the
file is saved as it is, and Flockdeck says why.

## Optimize imports

Ctrl+Alt+O (Ctrl+Shift+O on a Mac), or "Optimize imports" in the editor's
menu, sorts the file's imports and removes those it does not use, as the
language server does it. The file is left unsaved, as with a quick fix.

## Find in files

Ctrl+Shift+F (Cmd+Shift+F on a Mac) opens Search on "Text in files". When the
editor has text selected on one line, the search starts with it. To search
one folder, right-click it in the file tree and choose "Find in folder...",
which starts the search with that folder as the file mask. The project's
usual mask comes back the next time, unless you change the field.

Search and Replace in files say where they look, such as "In orchard, all 3
repositories. Files git ignores, binary files and links are not searched." In
a worktree they name it and the session working there, and say it is not the
project folder. A Regex pattern that is not valid says what is wrong with it
as you typed it, such as "a ( has no ) to close it". Lookahead, lookbehind and
backreferences are not supported.

Choose Match case, Whole word or Regex beside the field. They stay as you
left them, here and in Replace in files. Above the results, Search says how
many matches it found, in how many files. Each file is listed once, with its
path and match count, and its matches under it by line. The arrow keys move
from one match to the next, across files. The file mask chooses
which files are read: globs split by commas, such as `*.go, !vendor/`. A glob
that starts with `!` leaves files out. One with a `/` is matched against the
path from the top of the project, and one that ends in `/`, such as
`internal/api/`, takes the whole folder. A glob without a `/` is matched
against the file name. `*` matches any run of characters within a folder, `**`
crosses folders, `?` matches one character, and `[0-9]` one of the characters
in the brackets, with `[!0-9]` one that is not. Letter case does not matter. Search keeps the mask for each project. It lists up to
500 matches, each with the text that matched marked in its line, and Enter
on one opens the file at that line.

On Windows, files in OneDrive or another cloud folder that are online only
are passed over, so a search does not download them. Folder compare and
local history pass over them too. Opening one file still downloads it.

## Replace in files

Ctrl+Shift+H opens "Replace in files". It is also in Search (Ctrl+P), as the
"Replace in files" action, and as "Replace..." beside a "Text in files"
search, which takes the search with it.

1. Type what to find and what to replace it with. Choose Match case, Whole
   word or Regex. With Regex on, `$1` in the replacement is the first group,
   `${name}` a named group, and `$$` a dollar sign.
2. Press Preview. It lists every match, file by file, with the line around it
   and what the match becomes. Click a match's line number to open the file
   at that line. It lists up to 1,000 matches. For more, replace
   those, then preview again.
3. Untick the matches, or whole files, to leave as they are.
4. Press Replace. It says how many matches it replaced in how many files.
5. To take it back, press Undo replace under that line. Each file goes back
   to the version [local history](#local-history) kept just before the
   replace. A file written since the replace is left as it is and listed with
   the reason.

The file mask works as in [Find in files](#find-in-files). With only `!`
globs, every other file is searched.

A file that changed after the preview is left as it is and listed with the
reason. So is a file open in the editor with unsaved edits: save or close it,
then preview again. If you change the search or the replacement after a
preview, preview again before replacing. Replace needs an Owner device.

## TODO

The TODO view lists the comments in the checkout that hold TODO, FIXME, HACK or
XXX, grouped by file, with each line's text. Open it with the TODO button in
the tool window bar, the TODO tab beside Problems, or "TODO" in Search (Ctrl+P). Click
a line to open the file there. While the view is open, it updates when files
change on disk. Above the list, choose Project, Current file or Changed
files to list the items of every file, the file on screen, or the files git
reports as changed. When the file on screen or the changed files have none,
Show the whole project goes back to Project. "Filter TODO items" keeps the
items whose text or file has every word you type, such as `FIXME` or a
folder's name. When none match, the view says "No TODO items match the
filter." with Clear filter.

A word counts when it is a whole word in the same letter case, after the start
of a comment on its line: `//`, `/*`, `#`, `--` or `<!--`, or a line of a block
comment that starts with `*`. So `// TODO: rename` is listed, while a `todo`
in lower case, and a TODO with no comment start before it on its line, are
not. Files that git ignores are left
out, as they are in a text search. The view lists up to 500 items.

Change the words in Settings, Editor, under TODO. Type
them separated by spaces or commas, then press Save words, which says "Saved.
The TODO view lists these words." Each is letters, digits or `_`.

## Run configurations

A run configuration is a named command for a project, such as the tests or the
dev server. Open "Run configurations" from Search (Ctrl+P) to list them, and
press New run configuration to add one: a name, the command, and optionally
"Folder to run in, from the top of the project". The command is one line, as you would
type it in the terminal. Editing a configuration offers Save as new, which
saves what is in the dialog as a new configuration, named "*name* copy"
unless you renamed it, and leaves the one you edited as it was. As you type it, the dialog says whether the command
can also run in the test runner and be debugged. With nothing debugged or
tested yet, the Debug and Tests views have a Run configurations button too.

A configuration can also set its environment. "Env file in this folder"
names a file of `NAME=value` lines, such as `.env`, which is read each time
the configuration runs, tests or debugs. Blank lines and `#` comments are
passed over, a line may start with `export`, and a value may be quoted.
"Environment variables" takes one `NAME=value` a line, set over the env
file's. The list says what each configuration sets.

Run starts a new terminal in the dock, in the checkout open now, and types the
command into it. The terminal stays open when the command ends, so you can read
the output and type more. Each configuration is also in Search as "Run" and its
name.

Alt+F10 runs the last configuration again. It closes the terminal of the
earlier run first, so reruns do not pile up. If the command was changed since
it last ran, from this window or another, Alt+F10 opens the list instead, so
you see the new command before you run it.

When the checkout has a package.json, the list also shows its scripts under
"From package.json", each with what it runs. Add makes one a run
configuration. A script that is just `node --test` or `vitest` is added as
that command, `vitest` as `npx vitest`, so it can run in the test runner.
Any other is added as `npm run <name>`, or `pnpm`, `yarn` or `bun` when the
checkout has that tool's lock file. When that tool would also run the script's
pre or post script, such as `pretest` before `test`, the row shows it too.

The list offers two more kinds the same way. "From the Makefile" lists the
targets of the checkout's Makefile, each with the first lines of its recipe,
to add as `make <target>`. "Go programs" lists each folder whose `main.go` is
a Go program, with `package main` and `func main`, to add as `go run .` in
that folder, named after it. In a folder of repositories, each repository's
package.json and Makefile are offered.

Run configurations are kept by Flockdeck, not in the repository, so opening a
project never brings commands with it. A script becomes one only when you
add it, and the configuration keeps the command as you saw it. Adding, changing and running them needs
an Owner device. A Watch device sees their names but not their commands or
variables, which can hold a token.

## Debugging Go

A run configuration whose command is `go run` or `go test` has Debug beside
Run. Debug runs the program under Delve, the Go debugger, in a terminal of the
dock, where its output goes as with Run. Delve (`dlv`) has to be installed on
the machine.

Click left of a line number, or press Ctrl+F8 on the line, to set a
breakpoint; do it again to clear it. Breakpoints are kept for the project and
move with their lines as you edit. The Debug view lists the project's
breakpoints, before and during a debug session: click one to open its line,
and press Delete or its x to remove it. While the program runs, the Debug view
says how many breakpoints it can stop at, and with none, how to set one.

Right-click a breakpoint's dot or the gutter beside any line, or press
Ctrl+Shift+F8 (Cmd+Shift+F8 on a Mac) on the line, to give it:

- a condition, such as `i > 10`. The program stops there only when it is
  true.
- a hit count: `5` stops on the fifth time the line runs, `>= 5` on the fifth
  and after, and `% 5` on every fifth.
- a log message, such as `i is {i}`. A logpoint does not stop the program. Each
  time the line runs, it writes the message to the debug terminal, with each
  part in braces replaced by its value.

A dot with a condition or hit count has a small question mark, and a logpoint
is a diamond. A breakpoint shows hollow when Delve could not set it, such as on
a blank line or with a condition it cannot read. Point at the dot to see why.

When the program stops, the editor opens the file with the line marked, and
the Debug view in the dock shows:

- the step bar: Continue (F9), Step over (F8), Step into (F7), Step out
  (Shift+F8), Run to cursor, Pause and Stop. The step keys work anywhere in
  the window but a terminal while the program is stopped. Run to cursor (Alt+F9) runs to the
  caret's line, stopping sooner at a breakpoint on the way.
- the call stack. Click a frame to see its line and its variables. A frame's
  menu, by right-click or the menu key, has Copy frame and Copy stack, each
  the function and its file and line. When the
  program has more than one goroutine, pick one from the Thread list to see its
  frames; the steps then step that goroutine. Pause stops every goroutine.
- Evaluate: type an expression and press Enter to read it in the frame shown.
  It is read again at each stop. Alt+F8 puts the selected text in it. Watch adds
  the expression to the watches.
- Watches: type an expression and press Enter. Each one is read in the frame
  shown, at each stop. A watch added before the program stops is read at the
  next stop. A watch whose value changed since the last stop is marked, and
  screen readers hear it. Up to 20 are kept for the project in this browser.
- the frame's variables. A struct, slice or map opens when you click it, and a
  long slice shows its elements a hundred at a time. To change a variable's
  value in the stopped program, press F2 on it, or click its pencil, and type
  the new value.

The frames, the watches and the variables are each one Tab stop. Up and Down
move through them, Right opens a variable and Left closes it or goes to the one
it is in. Delete on a watch removes it.

Watches, Evaluate, conditions, log messages and new values read values. They
cannot call a function in the program.

Debugging needs an Owner device. A Watch device shows no breakpoints and
offers no Debug.

## Debugging Node.js and TypeScript

Flockdeck debugs Node.js and TypeScript programs with js-debug, the debug
adapter from Microsoft's vscode-js-debug. Install it yourself, in either of
these ways:

- Download `js-debug-dap-v<version>.tar.gz` from the vscode-js-debug
  releases on GitHub and unpack it. Open Settings, Editor, and under Debugging give
  the whole path to `js-debug/src/dapDebugServer.js` in the folder you
  unpacked it to, then press Save path. Flockdeck runs it with `node`, so
  Node.js has to be on the PATH.
- Install a package that puts `js-debug-adapter` on the PATH, and leave the
  path in Settings empty, or press Use the PATH to go back to it.

Saving the path says "Saved. The next debug session uses it."

Settings says which js-debug Flockdeck found, or what it is missing.

A run configuration whose command starts with `node`, `npm`, `npx`, `pnpm`,
`yarn`, `tsx` or `ts-node` then has Debug beside Run, such as `node
server.js`, `npm run dev` or `npx tsx src/main.ts`. Debug starts js-debug in
a terminal of the dock, and the program's output is written there. Each
Node.js process the program starts, such as the one `npm run` starts or a
child process, is debugged too.

Breakpoints, conditions, hit counts and logpoints work as for Go, and so do
the step bar, Run to cursor, the call stack, Evaluate, Watches and the
variables, including setting a value with F2. Conditions and log messages
are JavaScript. A breakpoint in a TypeScript file stops where the source
maps place it, for code built or run with source maps, as `tsx` and
`ts-node` do. When the program has more than one process or worker, each
of their threads is in the Thread list.

Watches and Evaluate read values without changing the program: an
expression that would change something, such as an assignment or a call
that writes, is refused.

In a JavaScript or TypeScript test file, the mark beside a test also has
Debug. It debugs that test alone, with the project's `node --test` or
`vitest` configuration nearest the file, as Run in the Tests view runs it.

## Running tests

A run configuration whose command is `go test`, `node --test`, `vitest` or
`pytest` has Test beside Run. `vitest` can also be run through `npx`, `pnpm`,
`yarn`, `bunx` or `npm exec`, and `pytest` as `python -m pytest`. Test runs it in the Tests view of the dock, which lists
each Go package or test file, its tests and subtests, with a tick, a cross or
a dash for passed, failed or skipped, and how long each took. Go tests show
as they finish. JavaScript tests show when the run ends, and vitest needs the
project's packages installed. Untick "Show passed" to hide the tests that passed.

Click a test to see its output. A test's menu, by right-click or the menu
key, has Run again, Go to the test, which opens the symbol search on its
function, and Copy name. In Go output, a file and line such as
`parse_test.go:42` opens the file at that line. Rerun runs everything again,
and with a test clicked, Rerun this runs that test. Rerun failed runs again each test that had a
failure, with all its subtests. When only one subtest failed, it runs that
subtest on its own. Stop ends a run.

Tick "Rerun on save" to run the latest run again each time you save a file
of the project. Flockdeck keeps it for the project, so it stays on after a
reload and on every device; Settings > This project has it too. Saves made close together run it once, and nothing runs
while the tests are still running.

History lists the latest 20 test runs of the project, newest first: when each
started, how long it took, how many tests passed, failed and were skipped,
and its slowest tests. Next to a run of a configuration that ran before, it
says which tests failed newly and which were fixed since then. Press History
again to go back to the latest run.

In a `_test.go` file, each test function has a green mark left of its line.
Click it to run or debug that test. Ctrl+Shift+F10 runs the test the caret is
in, and Ctrl+Shift+F9 debugs it (Ctrl+Shift+R and Ctrl+Shift+D on a Mac).

A JavaScript or TypeScript test file, such as `parse.test.ts` or a file under
`test/`, has the same mark beside each `test(...)` and `it(...)` whose name is
a plain string. Click it, or press Ctrl+Shift+F10, to run that test alone in
the Tests view, with the project's `node --test` or `vitest` configuration,
or choose Debug to [debug it](#debugging-nodejs-and-typescript).
When there are several, it uses the one whose folder is nearest the file. If
the project has none, add one first. A test inside a `describe` is named by
the `describe` and the test, as the Tests view lists it. A name built with
`${}` cannot be read from the file, so that test, and every test in a
`describe` with such a name, has no mark.

In a Go program, `func main` has a mark too. Click it to run or debug the
folder's `go run .` configuration. If the folder has none, Run or Debug makes
one first, named after the folder, which you can change in Run
configurations.

A `pytest` or `python -m pytest` configuration runs in the Tests view too,
listed by file, class and test. In a `test_*.py` or `*_test.py` file, each
`test_` function, `Test` class and `test_` method has a run mark, which runs
it alone with the project's pytest configuration nearest the file. Rerun and
the marks name each test by its pytest node id, such as
`tests/test_math.py::TestDiv::test_by_zero`. pytest has no Coverage run, and
its tests are run, not debugged.

A `go test` or `vitest` configuration also has Coverage, which runs its tests
and records which lines they ran. The editor then shows a bar beside each line
of code in those files: green where the tests ran it, half green and half red
where they ran part of it, and red where they did not run it. In the Tests
view, Coverage lists each package's and file's share of statements covered;
click a file to open it. Untick "Show coverage in the editor" to hide the
bars. They come back with the next coverage run. For vitest, the project needs
a coverage provider installed, `@vitest/coverage-v8` or
`@vitest/coverage-istanbul`.

Running tests needs an Owner device. On a Watch device the Tests view has no
Rerun, Rerun failed, Stop or History, and the editor shows no coverage.

## Live templates

Type a template's abbreviation and press Tab to write the template. Its fields
are selected one at a time: type over one and press Tab for the next, or
Shift+Tab for the one before. Where no template fits, Tab indents as usual. A
template is written only after a whole word, so `x.iferr` stays as it is.

| Abbreviation | Language | Writes |
| --- | --- | --- |
| `iferr` | Go | `if err != nil { return err }` |
| `forr` | Go | A `for ... := range` loop |
| `test` | Go | A test function |
| `main` | Go | `func main()` |
| `fn` | TypeScript and JavaScript | A function |
| `test` | TypeScript and JavaScript | A `test("...", () => {})` call |

Add your own in Settings, Live templates, with New template. Give an
abbreviation of letters, digits or `_`, the language it is for, or every
language, and the text. In the text, `${1:name}` is a field that starts as
"name", and `${}` is where the caret ends. One of yours comes before the
editor's own with the same abbreviation. Flockdeck keeps them for you; a
project's files never add one.

### Surround with

Alt+Shift+T (Cmd+Option+T on a Mac) puts a template round the selection.
Choose one from the menu at the caret:

| Language | Templates |
| --- | --- |
| Go | `if`, `for ... range` and a `{ }` block |
| TypeScript and JavaScript | `if`, `for ... of`, `try / catch` and a `{ }` block |
| Python | `if`, `for ... in`, `try / except` and `with` |
| Any file | `( )`, `[ ]` and the three kinds of quotes |

`if`, `for`, `try`, `with` and a block take every line the selection touches,
or the caret's line, and indent them one step further. Brackets and quotes
go round exactly the text selected, or the line's text when nothing is. The
template's fields, such as the condition of an `if`, are then filled in as a
live template's are, with Tab.

## Local history

Flockdeck keeps earlier versions of the text files in your open projects, on
the machine it runs on. It keeps a version when a file is opened, saved,
renamed or deleted, when a Claude session edits it, when git changes it (a
revert, pull, merge or resolved conflict), and when it changes on disk, as
from a command in a terminal. The first change from outside Flockdeck also
keeps the committed version from before it. Files in `.git`, files git
ignores, binary files and files over 1 MB are not kept.

"Local history" in a file's menus (its tab, the editor and the file tree), or
the Local history button of a file on a phone, lists the file's versions,
newest first. Each says when it was written and by
whom: You, the session's name, Git, or "Changed on disk" when Flockdeck cannot
tell. A change made while a session's Bash command runs carries that
session's name. The newest version is shown beside the file as it is now. Choose another
to compare that one.

"Restore this version" puts the version back. The file as it was is kept
first, and the notice has Undo, which puts it back as it was before the
restore. If the file was written since, as by a session, Undo is refused and
says so. A Watch device can look at the
history but cannot restore.

"Show history for this folder", in the file tree's menu on a folder or on the
empty space below the files, lists the files under the folder that have
versions kept, newest change first. A deleted file is marked "(deleted)".
Open it and restore a version to bring it back.

Settings, General, under Local history, sets how long
versions are kept (7 to 365 days, 30 by default) and how much space they may
take (64 MB to 4 GB, 256 MB by default). The oldest versions go first when
either limit is reached.
