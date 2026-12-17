# Language servers

Errors, hover and quick documentation, completion, signatures, inlay hints, go
to definition, implementations and type definition, find usages, call and type
hierarchies, rename, quick fixes and refactorings, symbol search, a file's
structure, formatting and folding come from language servers on the machine that runs Flockdeck. Flockdeck does not ship or download
them.

## Install

Go, with gopls:

```sh
go install golang.org/x/tools/gopls@latest
```

Flockdeck looks on `PATH`, then in `GOBIN`, `GOPATH/bin` and `~/go/bin`.

TypeScript and JavaScript, with Node:

```sh
npm install -g typescript-language-server typescript@5
```

Install `typescript@5`, not TypeScript 7, and use Node 22.22.2 or later.

Flockdeck looks for `typescript-language-server` on `PATH`. Flockdeck run by
systemd has its own `PATH`; see [headless.md](headless.md) for adding to it.

Python, with basedpyright:

```sh
pip install basedpyright
```

Flockdeck runs `basedpyright-langserver` from `PATH` for `.py` and `.pyi` files.
It checks in standard mode unless the project's `pyrightconfig.json` or
`pyproject.toml` sets another. It uses the first Python on `PATH` that is
outside the project, never one inside it, such as the project's `.venv`. A
virtual environment named with `venvPath` and `venv` in the project's
configuration is still read for its packages, but its Python is not run.

Python formatting, with ruff:

```sh
pip install ruff
```

basedpyright does not format, so Reformat code runs `ruff server` for Python
files. Like basedpyright's Python, it is taken from `PATH` outside the project.
It follows the project's `pyproject.toml`, `ruff.toml` or `.ruff.toml`, and
runs no other program. Its lint problems are not shown. Without ruff,
Reformat code for a Python file says to install it.

Restart Flockdeck after changing its `PATH`. A server installed into a folder
already on it is found the next time you open a file.

## What runs

A server starts when a file of its language is first opened, one for each
checkout, and stops after 10 minutes with no use. At most four run at once. A
server that stops working shows "*server* stopped. Restart" in the status bar;
click it to start the server again.

A Watch device starts no server.

Flockdeck runs only servers installed outside the project. The TypeScript
server uses the TypeScript installed beside it, so install `typescript@5` as
above.

## Claude Code's own LSP plugins

Claude Code has language server plugins of its own, separate from the servers
above. When a session starts and a server such as `gopls` is on `PATH` but its
plugin is not installed, Claude Code shows a dialog titled "LSP plugin
recommendation" in the session's terminal. "Yes, install" installs the plugin
for your whole Claude account (user scope), not only for that session.

Answer "Not now" or "Never for this plugin" to keep a plugin out, or "Disable
all LSP recommendations" to stop the dialog. To remove a plugin that was
installed:

```sh
claude plugin uninstall gopls-lsp@claude-plugins-official
```

## Rename

Rename (Shift+F6) asks the server what is at the caret first, and says so when
there is nothing to rename. After you type the new name, a preview lists every
file and line the rename changes, and nothing changes until you choose Rename
there. The files are then saved, so [local history](editor.md#local-history)
keeps the version before the rename, and you can restore it there. A file with
unsaved edits of its own keeps the rename unsaved with them.

A rename that would change a file outside the project or in `.git`, or create,
move or delete a file, is refused whole.

## Quick fixes, signatures and inlay hints

Alt+Enter (Ctrl+Enter or Option+Enter on a Mac) lists the server's quick fixes for
the problem at the caret, its refactorings for the selection, and Organize
imports. Only the ones that edit existing files in the project are listed;
none runs a command on the machine. A quick fix is made in the editor and left
unsaved.

Refactor this, Ctrl+Alt+Shift+T (Ctrl+T on a Mac), lists only the server's
refactorings, such as extracting the selection to a variable or a function,
or inlining one. Select the code first; at a caret, the server offers what it
can do there. "No refactorings here" means the server has none for that
place.

Completion shows the chosen item's documentation beside the list. gopls
sends it with the items; a server that sends it on request, such as the
TypeScript and Python servers, is asked for it when you move to an item, and
only the item you are on is shown.

Typing ( or , in a call shows the call's signature above it, with the argument
being typed in bold. Ctrl+Shift+Space (Cmd+Shift+Space on a Mac) shows it
without typing, and Esc hides it.

Inlay hints show what the server knows between the code, such as the type of a
variable or the name of a parameter. Turn them on with "Inlay hints" in
Settings, Editor. They are off by default.

## Problems

The Problems window, Alt+6 or the triangle in the tool window bar, lists every error,
warning and note the language servers have reported for the checkout, grouped
by file. Tick Errors, Warnings or Information to choose what it shows; errors
and warnings are shown at first. When the kinds ticked leave nothing to
show, Show every kind ticks them all again. Click a problem to open the file
at its line. A problem's menu, by right-click or the menu key, has Go to the
problem and Copy problem, which copies its file, line, column, source and
whole message as a compiler prints them, ready to paste into a session. A
message of several lines shows whole when you point at the row.
In the editor, F2 goes to the next problem in the file and Shift+F2 to the
previous one, round from the end to the start.

A server's problems for a file are listed while the file is open in the
editor or the server reports them. The window shows up to 1,000.

## Going round the code

Ctrl+B, or Ctrl+click, goes to where the name at the caret is defined.
Go to implementations (Ctrl+Alt+B) goes to where an interface or method is
implemented, and Go to type definition (Ctrl+Alt+Shift+B) to where the type
of a variable is defined. Where there are several places, the dock lists them.

Call hierarchy (Ctrl+Alt+H) lists in the dock the functions that call the one
at the caret. Open one to see what calls it, a level at a time, and switch to
Callees for what it calls. Type hierarchy (Ctrl+Alt+Shift+H) lists the
supertypes and subtypes of a type the same way. In Go, gopls shows a type
hierarchy from version 0.17.

Quick documentation (Ctrl+Alt+Q) shows the hover card for the name at the
caret, until the caret moves or you press Esc. All of these are also in the
editor's right-click menu, and [Keys](keys.md#in-the-editor) lists their keys
on a Mac.

## Large files and definitions

Files over 384 KB get no code intelligence. Go to definition, Find usages and
the call hierarchy open a file outside the project, such as one in the
standard library, at its line, read only. The tab says the file is outside
the project. To search TypeScript
symbols, open one of the project's TypeScript files first.
