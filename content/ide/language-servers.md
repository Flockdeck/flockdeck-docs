# Language servers

Errors, hover, completion, go to definition, find usages, rename, quick fixes,
symbol search, formatting and folding come from language servers on the machine that runs the host. Flockdeck does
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

Keep `typescript@5`: TypeScript 7 has no `tsserver.js`, which the server needs.
`typescript-language-server` 6.1 needs Node 22.22.2 or later.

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

Restart the host after changing its `PATH`. A server installed into a folder
already on it is found the next time you open a file.

## What runs

A server starts when a file of its language is first opened, one for each
checkout. It stops after 10 minutes with no use, and starts again when needed.
At most four run at once. A server that uses more than 2 GB is stopped. A
server that crashes is restarted twice, then left stopped with a "Restart" item
in the status bar. A missing server is written to the host's log.

A device that can only watch starts nothing and sends nothing to a server.

The host never runs a server program found inside a project. It tells the
TypeScript server to use the TypeScript installed beside it, so install
`typescript@5` as above. Without it the server uses the project's own
`node_modules`, which runs code from the repository. gopls and tsserver read the
project's configuration, and gopls runs the `go` command in it.

## Claude Code's own LSP plugins

Claude Code has language server plugins of its own, separate from the servers
above. When a session starts and a server such as `gopls` is on `PATH` but its
plugin is not installed, Claude Code shows a dialog titled "LSP plugin
recommendation" in the session's terminal. "Yes, install" installs the plugin
for your whole Claude account (user scope), not only for that session.
Flockdeck leaves the dialog as Claude Code shows it.

Answer "Not now" or "Never for this plugin" to keep a plugin out, or "Disable
all LSP recommendations" to stop the dialog. To remove a plugin that was
installed:

```sh
claude plugin uninstall gopls-lsp@claude-plugins-official
```

## Limits

Files over 384 KB get no code intelligence. Quick fixes are only those that
edit existing files in the project, and they leave the files unsaved. A
definition outside the project, such as one in the standard library, is named
but not opened. TypeScript finds symbols only while one of its files is open,
and may answer a hover with `any` in the first second after starting.
