---
type: CLI Command
title: docdrift relay
description: Compares the relay's captured serve -h with the self-hosting configuration page and an allowlist, and exits 1 when they disagree.
resource: tools/docdrift/main.go
tags: [docs, drift]
timestamp: 2026-12-10T00:00:00Z
code_paths: [tools/docdrift/main.go]
---
```
docdrift relay -help FILE -docs FILE -allow FILE [-baseline-docs FILE]
```

`relay` is the only mode. It reads `flockdeck-relay serve -h` (see [relay parser](/packages/docdrift-relay-parser.md)) and, in CI, checks `content/self-hosting/configuration.md`.

| Flag | Meaning |
|---|---|
| `-help` | Captured `-h` output of a released binary |
| `-docs` | The page to check |
| `-allow` | Allowlist of deliberate omissions, see [allowlist format](/data/allowlist-files.md) |
| `-baseline-docs` | The page as the base branch has it. Only findings absent from the base fail |

`-help`, `-docs` and `-allow` are all required (`load` errors otherwise).

With `-baseline-docs`, the check runs twice. Findings the head has and the base lacks are printed as `- <finding>` and fail. Findings already on the base are printed as `note (already so on the base branch, not failing this PR)`. Allowlist findings always count, because the baseline run shares the snapshot and allowlist with the head run and would otherwise hide a stale entry. Membership is tested with `slices.Contains`.

Exit status: 0 nothing (new) to report, 1 findings, 2 could not run (bad usage, unreadable file, a help format with no recognised heading, an allowlist entry with no reason). With no arguments it prints a usage line and exits 2. Any other mode exits 2 with "unknown check".

Used by [Docs guards](/ci/docs-guards.md) and [Docs drift](/ci/docs-drift.md).
