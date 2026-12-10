---
type: Build Step
title: Page generation by docgen
description: How ide/ and self-hosting/ are produced from this repo's content/ by the flockdeck repository's cmd/docgen.
resource: tools/docdrift/generated.sh
tags: [generator, docs]
timestamp: 2026-12-10T00:00:00Z
code_paths: [tools/docdrift/generated.sh, .docs-generated-from, .github/workflows/docs-drift.yml, .github/workflows/docs-guards.yml, README.md]
---
The pages are built by `cmd/docgen` in the public `Flockdeck/flockdeck` repository (run as `go run ./cmd/docgen -out <dir>`). Its inputs are this repository's `content/ide/*.md` and `content/self-hosting/*.md`, read from `-out`. It writes `ide/*.html` and `self-hosting/*.html`, plus `index.html`, `docs.css`, the fonts and the icons from its embedded assets. This repository holds the Markdown and the output, and no generator code.

Flow:
1. A flockdeck release exists.
2. A maintainer runs `tools/docdrift/generated.sh regenerate [TAG]` ([generated.sh](/cli/generated-sh.md)). `ide/` and `self-hosting/` are rewritten and the [stamp](/data/docs-generated-from.md) updated; if docgen fails, the old pages are put back.
3. The diff is reviewed and committed as a PR.
4. On pull requests the [Generated files match](/ci/docs-guards.md) job regenerates from the stamped tag and fails on any difference.
5. Daily, [Docs drift](/ci/docs-drift.md) regenerates from the latest release and opens an issue if pages would change.

Nothing opens a regeneration PR automatically. Step 2 is always done by hand, prompted by the drift issue.

A change to `content/ide/*.md` or `content/self-hosting/*.md` alone also fails the check until regenerated, because those files are inputs to docgen.

Go toolchain: [GOTOOLCHAIN](/config/gotoolchain.md) is set to `auto` so docgen's own `go.mod` can pull a newer Go than the one set up.

Related: [layout](/data/site-layout.md), [hand-edit gotcha](/gotchas/generated-pages-hand-edit.md), [moved tag gotcha](/gotchas/moved-release-tag.md).
