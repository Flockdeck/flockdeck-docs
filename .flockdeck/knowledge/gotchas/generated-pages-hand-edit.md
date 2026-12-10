---
type: Gotcha
title: Generated pages must not be edited by hand
description: ide/ and self-hosting/ HTML is overwritten by docgen, and the PR guard fails on any manual edit.
resource: tools/docdrift/generated.sh
tags: [generator]
timestamp: 2026-12-10T00:00:00Z
code_paths: [tools/docdrift/generated.sh, .github/workflows/docs-guards.yml, .github/workflows/docs-drift.yml]
---
`generated.sh check` regenerates from the stamped flockdeck and fails with "Do not edit self-hosting/*.html or ide/*.html directly." The same failure occurs when `content/ide/*.md` or `content/self-hosting/*.md` changes without regeneration, because those files are docgen inputs.

Edit the Markdown in `content/` here, then run `generated.sh regenerate` and commit both. See [page generation](/build/regenerate-pages.md), [generated.sh](/cli/generated-sh.md), [layout](/data/site-layout.md).
