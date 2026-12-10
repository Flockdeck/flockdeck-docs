# Language servers

Errors, hover, completion, go to definition, find usages, rename, quick fixes,
symbol search, a file's structure, formatting and folding come from language servers on the machine that runs the host. Flockdeck does
not ship or download them.

## Install

Go, with gopls:

```sh
go install golang.org/x/tools/gopls@latest
```

The host looks on `PATH`, then in `GOBIN`, `GOPATH/bin` and `~/go/bin`.

TypeScript and JavaScript, with Node:

```sh
npm install -g typescript-language-server typescript@5
```

Install `typescript@5`, not TypeScript 7, and use Node 22.22.2 or later.

The host looks for `typescript-language-server` on `PATH`. A host run by
systemd has its own `PATH`; see [headless.md](headless.md) for adding to it.

Python, with basedpyright:

```sh
pip install basedpyright
```

The host runs `basedpyright-langserver` from `PATH` for `.py` and `.pyi` files.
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

Restart the host after changing its `PATH`. A server installed into a folder
already on it is found the next time you open a file.

## What runs

A server starts when a file of its language is first opened, one for each
checkout, and stops after 10 minutes with no use. At most four run at once. A
server that stops working shows "<server> stopped. Restart" in the status bar;
click it to start the server again.

A Watch device starts no server.

The host runs only servers installed outside the project. The TypeScript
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

## Large files, quick fixes and definitions

Files over 384 KB get no code intelligence. Quick fixes edit existing files in
the project and leave them unsaved. A definition outside the project, such as
one in the standard library, is named but not opened. To search TypeScript
symbols, open one of the project's TypeScript files first.
