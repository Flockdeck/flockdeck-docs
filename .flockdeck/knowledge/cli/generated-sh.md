---
type: CLI Command
title: generated.sh
description: Regenerates, verifies, or reports drift of the docgen-produced pages from the flockdeck repository.
resource: tools/docdrift/generated.sh
tags: [generator, docs]
timestamp: 2026-12-10T00:00:00Z
code_paths: [tools/docdrift/generated.sh, .docs-generated-from]
---
```
generated.sh regenerate [TAG]
generated.sh check
generated.sh upstream REPORT
```

| Mode | What it does |
|---|---|
| `regenerate [TAG]` | Clones `Flockdeck/flockdeck` at TAG (default: latest GitHub release via `gh release view`), moves `self-hosting/` and `ide/` aside, runs `generate` into the repo root, and writes `<tag> <sha>` to the [stamp](/data/docs-generated-from.md). If docgen fails it restores the old directories and exits 1 |
| `check` | Clones the stamped tag, requires the tag to still point at the stamped SHA, regenerates into a scratch copy and fails if anything differs |
| `upstream REPORT` | Same against the latest release. Writes changed pages to REPORT, and the tags to `REPORT.latest` and `REPORT.stamped`. Exits 0 whether or not there is drift |

Helpers:
- `generate OUT` runs `go run ./cmd/docgen -out OUT` from the cloned flockdeck. All three modes use it.
- `committed_tree DIR` extracts `git archive HEAD` into DIR. `check` and `upstream` work from it, not the working copy, so they see what CI sees and not CRLF or uncommitted edits.
- `scratch_copy` is the committed tree with `self-hosting/` and `ide/` removed, so a page docgen no longer makes shows up as "only in the repo".
- `changed_pages` runs `diff -rq` between a second committed tree and the scratch copy and rewrites its lines as `changed:`, `only in the repo (docgen no longer makes it):` or `missing from the repo (docgen makes it):`.

Moved tag: `check` fails with a message to regenerate if the tag no longer resolves to the stamped SHA. Any other argument prints the header lines and exits 2.

Needs `gh`, `git`, `go`, `tar`. The generator is `cmd/docgen` in the flockdeck repository; see [page generation](/build/regenerate-pages.md). Used by [Docs guards](/ci/docs-guards.md) (`check`) and [Docs drift](/ci/docs-drift.md) (`upstream`). Env: [GOTOOLCHAIN](/config/gotoolchain.md), [GH_TOKEN](/config/gh-token.md).
