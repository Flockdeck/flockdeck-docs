# Keys

F1 lists the keys, with any you have changed, F1 itself and, in the desktop
app, Go to line among them. Change the ones in the first table
under Settings, Keys. A change made on a Mac applies to
Macs, and one made on Windows or Linux applies there. Settings refuses a key
the browser keeps for itself, one terminals use, and one the editor already
has, since inside a file the editor's key comes first. It says what already
uses it. On a Mac the desktop app's menu bar lists these actions with their
keys.

| Action | Windows and Linux | macOS |
| --- | --- | --- |
| Search files, sessions, actions, settings and symbols | Ctrl+P, or Shift twice | Cmd+P, or Shift twice |
| Go to symbol | Alt+Shift+N | Cmd+Option+O |
| Files | Alt+1 | Cmd+Option+1 |
| Sessions | Alt+2 | Cmd+Option+2 |
| Changes | Alt+3 | Cmd+Option+3 |
| Worktrees | Alt+4 | Cmd+Option+4 |
| Team | Alt+5 | Cmd+Option+5 |
| Problems | Alt+6 | Cmd+Option+6 |
| Structure | Alt+7 | Cmd+Shift+7 |
| Show or hide terminal | Alt+0 | Cmd+Option+0 |
| Next session that needs you | Alt+J | Cmd+Option+] |
| Previous session that needs you | Alt+K | Cmd+Option+[ |
| Next session | Alt+Shift+J | Cmd+Option+9 |
| Previous session | Alt+Shift+K | Cmd+Option+8 |
| Save the open file | Ctrl+S | Cmd+S |
| Find in files | Ctrl+Shift+F | Cmd+Shift+F |
| Replace in files | Ctrl+Shift+H | Cmd+Shift+H |
| Run the last configuration again | Alt+F10 | Cmd+F10 |
| Run to cursor, while debugging | Alt+F9 | Cmd+F9 |
| Evaluate expression, while debugging | Alt+F8 | Cmd+Option+F8 |
| Back | Alt+- | Cmd+[ |
| Forward | Alt+= | Cmd+] |
| Recent files | Ctrl+E | Cmd+E |
| Recent locations | Ctrl+Shift+E | Cmd+Shift+E |
| Bookmark the line | Ctrl+F2 | Cmd+F2 |
| Bookmark the line with a mnemonic | Alt+Shift+F2 | Cmd+Option+F2 |
| Bookmarks | Ctrl+Shift+F2 | Cmd+Shift+F2 |
| Settings | Ctrl+, | Cmd+, |
| Select the file on screen in Files | Alt+F1 | Cmd+Option+F1 |
| Split right | Ctrl+\\ | Cmd+\\ |
| Go to line, in the desktop app | Ctrl+G | Cmd+L |
| Next or previous region: toolbar, stripes, panes, editor, status bar | F6 or Shift+F6 | F6 or Shift+F6 |
| Commit, from the message box; from the changed files, go to the message box | Ctrl+Enter | Cmd+Enter |
| Start session, from New session | Ctrl+Enter | Cmd+Enter |
| Merge, from Confirm merge | Ctrl+Enter | Cmd+Enter |

Search finds any file in the project by the letters of its path in order,
those git tracks first, filtered on the machine as you type.

Search lists every action that has a key, by the name its key has here and in
Settings, among them each tool window, Go to symbol, Save and Split right,
and the session menu's items, such as Interrupt, with its keys beside it.
Settings in Search use the words their pages show, and the words someone new
types for them: "sign in", "log in" or "login" finds Claude's Sign-in,
"default model" and "default provider" find the project's model and provider
for new sessions, "start at login" finds starting Flockdeck when you sign in,
and "sound" or "do not disturb" find system notifications.

Search finds an action by other words for it too: "stop" or "kill" finds End
session, "delete" finds Remove, "preferences" finds Settings, and "shell"
finds the terminal. While Files, Changes, Worktrees, the git log, Projects,
Sessions, Scratches, All changes or Team is on screen, Search also lists the
menu of the row last focused or right-clicked there, beside the row's name.

A button with a key shows the key when you hover over it, as the tool
stripe's buttons do.

On macOS the app writes Option as Alt. No Mac default uses Option with a letter,
digit or punctuation key, so Option keeps typing characters such as the en
dash. While a terminal has the focus, it gets
every key except Files to Problems, Structure, Show or hide terminal, the next and
previous session and the next and previous session that needs you, and Run the
last configuration again, which work from a terminal too.

The keys for Files to Problems and Structure move the focus into the window they
show. Pressed again while the focus is there, they hide it and put the focus
back where it was. Worktrees is a tab, so its key puts the focus back and
leaves the tab open. In the file tree, Changes, Structure and the session and
team lists, the arrow keys move, Home and End go to the first and last row,
and Tab leaves the list; coming back lands on the row you left. Type the start
of a name to go to it, even when its row is scrolled out of sight.

Esc in a pane outside the editor puts the focus back in the editor, unless
the focus is in a field or a menu is open. F6 and Shift+F6 move between the
regions of the window, back to where the focus was in each, from a terminal
too. In the editor, Shift+F6 is Rename. A window with a mouse keeps this
layout however narrow it is, such as a small screen at 200% zoom.

## In the editor

These keys work while the editor has the focus, and cannot be changed.

| Action | Windows and Linux | macOS |
| --- | --- | --- |
| Add a caret | Alt+click | Option+click |
| Select a column | Alt+Shift+drag, or drag with the middle button | Option+Shift+drag, or drag with the middle button |
| Select the word, then add each next occurrence | Alt+G | Ctrl+G |
| Take the newest occurrence out again | Alt+Shift+G | Ctrl+Shift+G |
| Select every occurrence | Ctrl+Alt+Shift+G | Ctrl+Cmd+G |
| Fold the block at the caret | Ctrl+- | Cmd+- |
| Unfold the block at the caret | Ctrl+= | Cmd+= |
| Fold or unfold every block | Ctrl+Shift+- or Ctrl+Shift+= | Cmd+Shift+- or Cmd+Shift+= |
| Reformat the selection, or the file | Ctrl+Alt+L | Ctrl+Shift+L |
| Optimize imports | Ctrl+Alt+O | Ctrl+Shift+O |
| Go to definition | Ctrl+B | Cmd+B |
| Go to implementations | Ctrl+Alt+B | Ctrl+Shift+I |
| Go to type definition | Ctrl+Alt+Shift+B | Ctrl+Shift+B |
| Find usages | Alt+F7 | Option+F7 |
| Call hierarchy | Ctrl+Alt+H | Ctrl+Shift+H |
| Type hierarchy | Ctrl+Alt+Shift+H | Ctrl+Shift+T |
| Quick documentation | Ctrl+Alt+Q | Ctrl+J |
| Rename a symbol | Shift+F6 | Shift+F6 |
| Quick fixes and refactorings | Alt+Enter | Ctrl+Enter or Option+Enter |
| Refactor this: the server's refactorings only | Ctrl+Alt+Shift+T | Ctrl+T |
| Surround the selection, or the line, with if, for, try, a block, brackets or quotes | Alt+Shift+T | Cmd+Option+T |
| Show the parameters of the call | Ctrl+Shift+Space | Cmd+Shift+Space |
| Duplicate the selection, or the line | Ctrl+D | Cmd+D |
| Move the line up or down | Alt+Shift+Up or Down | Option+Shift+Up or Down |
| Comment or uncomment the lines | Ctrl+/ | Cmd+/ |
| Put a block comment round the selection, or take it away | Ctrl+Shift+/ | Cmd+Option+/ |
| Join the next line onto the caret's, or the selected lines into one | Ctrl+Shift+J, in the desktop app | Ctrl+Shift+J |
| Toggle the case of the word at the caret, or of the selection | Ctrl+Shift+U | Cmd+Shift+U |
| Paste one of the last 20 texts copied or cut in the editor | Ctrl+Shift+V | Cmd+Shift+V |
| Extend the selection | Alt+Shift+Right | Option+Up |
| Shrink the selection | Alt+Shift+Left | Option+Down |
| Next or previous problem in the file | F2 or Shift+F2 | F2 or Shift+F2 |
| Write the live template before the caret, then go to its next or previous field | Tab, then Tab or Shift+Tab | Tab, then Tab or Shift+Tab |
| Set or clear a breakpoint | Ctrl+F8 | Cmd+F8 |
| Edit the line's breakpoint: condition, hit count or log message | Ctrl+Shift+F8 | Cmd+Shift+F8 |
| Run or debug the test the caret is in | Ctrl+Shift+F10 or Ctrl+Shift+F9 | Ctrl+Shift+R or Ctrl+Shift+D |
| Next or previous conflict, in the merge editor | Ctrl+F7 or Ctrl+Shift+F7 | Cmd+F7 or Cmd+Shift+F7 |
| Next or previous change, in a diff | Ctrl+F7 or Ctrl+Shift+F7 | Cmd+F7 or Cmd+Shift+F7 |
| Next or previous changed file, in a diff | Alt+Down or Alt+Up | Option+Down or Option+Up |
| Next or previous comment, in a branch's diff | Alt+Shift+Down or Alt+Shift+Up | Option+Shift+Down or Option+Shift+Up |
| Next or previous line that can be picked, in one file's diff | Down or Up | Down or Up |
| Pick a line, or every line from the last one picked, in one file's diff | Space or Shift+Space | Space or Shift+Space |

In a browser tab on Windows and Linux, the browser keeps Ctrl+Shift+J for its
console, so Join lines is in the editor's right-click menu instead. The
desktop app, and a Mac, get the key.

Alt+J and Alt+Shift+J go to the next session that needs you and the next
session from anywhere, the editor included. On a Mac, where Option with a
letter types a character, the editor's occurrence keys are Ctrl+G and its
kin. In the desktop app, Ctrl+W and Ctrl+Shift+W (Cmd+W and Cmd+Shift+W on a Mac) also
extend and shrink the selection. In a browser tab, that key closes the tab. [Editing](editor.md) has more on carets,
folding and formatting.

While a program being debugged is stopped, F9 continues, F8 steps over, F7
steps into and Shift+F8 steps out, from anywhere in the window but a
terminal, which keeps those keys for its program. [Debugging
Go](editor.md#debugging-go) and [Debugging Node.js and
TypeScript](editor.md#debugging-nodejs-and-typescript) have more.

In a diff, a branch's or one file's from Changes, Ctrl+F7 and Ctrl+Shift+F7
(Cmd on a Mac) go to the next and previous change, and Alt+Down and Alt+Up
(Option on a Mac) to the next and previous file. Each says which change or
file it reached, of how many, for screen readers too.
[Keys in the diff](review.md#keys-in-the-diff) has the rest.

## Menus

Right-click opens Flockdeck's own menu, not the browser's: in the editor, on
tabs, files, Changes rows, worktrees, sessions, projects, terminals and text
fields. From the keyboard, press the Menu key or Shift+F10 to open the menu for
what has the focus. In a terminal Shift+F10 goes to the program, so use the
Menu key there. The arrow keys move through the menu, Enter chooses, and Esc or
Tab closes it. Keyboard shortcuts (F1) lists these keys too.

On a touch screen, a long press opens the same menus: on a button, tab or row,
the menu of that item; in a text field, Cut, Copy, Paste and Select all; on a
link, Open link and Copy link address; on selected text, Copy. A long press on
text that is not selected is left to the browser, which selects the word and
shows its handles. Long-press the selection again for Copy.

A menu opens once the finger has been held still for a moment. Moving the
finger scrolls instead, and lifting it early is a tap. On an iPad with a mouse
or trackpad, a secondary click opens the menu as it does on a computer.

On a touch screen, such as a tablet, everything you tap is at least 44 pixels
tall, and the tab bars, tool window bar and status bar are taller to fit.

A Watch device's menus leave out the items that change something. When the browser
does not let Flockdeck read the clipboard, Paste says to press Ctrl+V (Cmd+V)
instead, or on a touch screen to paste from the keyboard.

In a terminal, Ctrl+Shift+C copies the selection and Ctrl+Shift+V pastes, and
Ctrl+C copies when text is selected. Ctrl+C and Ctrl+V otherwise go to the
program. On a Mac, Cmd+C and Cmd+V copy and paste. Ctrl and the mouse wheel
(Cmd and the wheel on a Mac) make the terminal's text bigger or smaller in
this window; Reset text size, in the terminal's menu, goes back to the size
in Settings.

Paste in a terminal, from the menu or the keys, keeps tabs and line breaks and
drops every other control character. Copied text cannot end the paste early and
press keys in the shell or in Claude.

A terminal scrolled up from its newest output shows Latest, which goes back
to it. Shells of the same name are told apart in the terminal's tabs, as
"bash (2)". A shell tab's menu has Close other shells, and Rename shell...,
whose name shows in every window until the shell is closed. A terminal's
right-click menu has Find in terminal, which searches that terminal, and
Ctrl+Shift+F (Cmd+F on a Mac) opens it on the terminal you are in; the
program does not get the key. On the phone the key goes to the program.
Past 1,000 matches, Find says "More than 1,000 matches. Narrow the search."
With none, it says how far back it looked, such as "No matches in the last
10,000 lines", the lines the terminal keeps.

A paste into a terminal goes to the program as if typed, all of it. A paste
over 100,000 characters asks first, "Paste this much?", with its size.

A web address in a terminal opens in a new browser tab with Ctrl+click
(Cmd+click on a Mac), and so does a link a program writes as a link. In the
desktop app, these and links to other sites open in the system browser. A
path of a file in the project opens in the editor at its line and column the
same way, in the forms tools print them: `src/app.ts:12:5`,
`src/app.ts(12,5)` from tsc and MSBuild, `File "tool.py", line 40` from
Python, and Windows paths with backslashes or a drive letter. A session's terminal looks
for the file in the session's checkout first, which in a folder of several
repositories is its repository. A plain click selects text, as in other
terminals.

## Keys the system may take first

Some Linux desktops use Alt with a function key for the window: Alt+F7 (Find
usages) moves it, Alt+F8 (Evaluate expression) resizes it, Alt+F9 (Run to
cursor) minimises it and Alt+F10 (Run the last configuration again)
maximises it. KDE and some GNOME versions open their launcher with Alt+F1
(Select in Files). Where the desktop takes one of these, change the
desktop's key, or change Flockdeck's in Settings > Keys.

On a Mac, Cmd+[ and Cmd+] are Back and Forward, so the editor indents with
Tab and Shift+Tab.

## Keyboard and screen readers

Every control can be reached and used from the keyboard. Tab moves between
controls, and a blue ring marks the one with the focus. F6 and Shift+F6 move
between the toolbar, the tool window bar, the panes, the editor, the status
bar and a notice on screen. In the editor, where Tab indents, Escape then Tab
moves on; a screen reader hears "Tab indents. Press Escape, then Tab, to move
on from the editor. F6 moves to the next part of the window."

Each tab strip, the tool window bar, the file tree and Structure is one Tab
stop. The arrow keys move inside it, Home and End go to the first and last
item, and in a tree, Right and Left open and close a folder and typing
letters goes to the next name that starts with them. Delete closes the tab in
focus and leaves the focus on the tab shown next. Delete on a bookmark,
breakpoint or watch row removes it and moves the focus to the nearest row
left, and dismissing a notice or a toast moves it to the nearest control. The
arrow keys
move a splitter between panes, and Enter puts it back. A floating pane's
Options has Move and Resize, which move or size it with the arrow keys
(see [Arranging panes](editor.md#arranging-panes)).

A dialog keeps Tab inside it, Esc closes it, and the focus goes back to the
control that opened it. Menus work the same way.

A screen reader hears the name of every button, including those drawn as an
icon, and finds the toolbar, the tool windows, each editor group and the
status bar as regions. Each view has a heading, and the view under a tab strip
is the selected tab's panel. It reads a session's state as it changes, the
number of sessions waiting, notices, tests as they start and when they end, a
shell or run that ends, and short confirmations such as "Copied.". A tab or file with
edits not saved reads "unsaved". A notice with an action, such as Undo, stays
until you dismiss it. To have a terminal's output read, turn on screen reader
mode under Settings > Terminal.

Flockdeck has no animations. When the system asks for less motion, the
caret in the editor and the terminal stops blinking. Text meets the WCAG AA
contrast ratio of 4.5 to 1, and control edges and the focus ring 3 to 1.

On the phone, everything you tap is at least 44 pixels. A screen that opens
moves the focus to its title, and Back returns it to the row you opened it
from. Each session row reads its state, such as waiting or working, and a
card that arrives on the session you are looking at is read out.
