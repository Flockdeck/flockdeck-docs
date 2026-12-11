# Keys

F1 lists the keys, with any you have changed. Change the ones in the first table
under Settings, "Appearance, keys, terminal".

| Action | Windows and Linux | macOS |
| --- | --- | --- |
| Search files, sessions and actions | Ctrl+P, or Shift twice | Cmd+P, or Shift twice |
| Go to symbol | Alt+Shift+N | Option+Shift+N |
| Files | Alt+1 | Option+1 |
| Sessions | Alt+2 | Option+2 |
| Changes | Alt+3 | Option+3 |
| Worktrees | Alt+4 | Option+4 |
| Team | Alt+5 | Option+5 |
| Structure | Alt+7 | Option+7 |
| Show or hide terminal | Alt+0 | Option+0 |
| Next session that needs you | Alt+J | Option+J |
| Previous session that needs you | Alt+K | Option+K |
| Save the open file | Ctrl+S | Cmd+S |
| Replace in files | Ctrl+Shift+H | Cmd+Shift+H |
| Run the last configuration again | Alt+F10 | Option+F10 |
| Back | Alt+- | Option+- |
| Forward | Alt+= | Option+= |
| Recent files | Ctrl+E | Cmd+E |
| Recent locations | Ctrl+Shift+E | Cmd+Shift+E |
| Bookmark the line | Ctrl+F2 | Cmd+F2 |
| Bookmarks | Ctrl+Shift+F2 | Cmd+Shift+F2 |
| Commit, from the message box | Ctrl+Enter | Cmd+Enter |
| Start, from New session | Ctrl+Enter | Cmd+Enter |

On macOS the app writes Option as Alt. While a terminal has focus it gets every
key except the Alt (Option) ones, so those work from a terminal too.

## In the editor

These keys work while the editor has the focus, and cannot be changed.

| Action | Windows and Linux | macOS |
| --- | --- | --- |
| Add a caret | Alt+click | Option+click |
| Select a column | Alt+Shift+drag, or drag with the middle button | Option+Shift+drag, or drag with the middle button |
| Select the word, then add each next occurrence | Alt+J | Option+J |
| Take the newest occurrence out again | Alt+Shift+J | Option+Shift+J |
| Select every occurrence | Ctrl+Alt+Shift+J | Cmd+Option+Shift+J |
| Fold the block at the caret | Ctrl+- | Cmd+- |
| Unfold the block at the caret | Ctrl+= | Cmd+= |
| Fold or unfold every block | Ctrl+Shift+- or Ctrl+Shift+= | Cmd+Shift+- or Cmd+Shift+= |
| Reformat the selection, or the file | Ctrl+Alt+L | Cmd+Option+L |
| Go to definition | Ctrl+B | Cmd+B |
| Find usages | Alt+F7 | Option+F7 |
| Rename a symbol | Shift+F6 | Shift+F6 |

Alt+J is the editor's while the editor has the focus. Anywhere else it goes to
the next session that needs you. If you move that shortcut to other keys, the
editor keeps Alt+J. [Editing](editor.md) has more on carets, folding and
formatting.

## Menus

Right-click opens Flockdeck's own menu, not the browser's: in the editor, on
tabs, files, Changes rows, worktrees, sessions, projects, terminals and text
fields. From the keyboard, press the Menu key or Shift+F10 to open the menu for
what has the focus. In a terminal Shift+F10 goes to the program, so use the
Menu key there. The arrow keys move through the menu, Enter chooses, and Esc or
Tab closes it.

On a touch screen, a long press opens the same menus: on a button, tab or row,
the menu of that item; in a text field, Cut, Copy, Paste and Select all; on a
link, Open link and Copy link address; on selected text, Copy. A long press on
text that is not selected is left to the browser, which selects the word and
shows its handles. Long-press the selection again for Copy.

Safari on iPhone and iPad does not pass a long press on to the page, so there a
long press opens no Flockdeck menu. In text and fields you get iOS's own edit
menu, and on buttons, tabs and rows nothing appears. Use the item's own buttons
instead. On an iPad with a mouse or trackpad, a secondary click opens the menu
as it does on a computer.

Items that change something are greyed out on a Watch device. When the browser
does not let Flockdeck read the clipboard, Paste says to press Ctrl+V (Cmd+V)
instead, or on a touch screen to paste from the keyboard.

Paste in a terminal, from the menu or the keys, keeps tabs and line breaks and
drops every other control character. Copied text cannot end the paste early and
press keys in the shell or in Claude.
