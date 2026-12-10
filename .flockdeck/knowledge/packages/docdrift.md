---
type: Module
title: docdrift
description: A Go program that checks the self-hosting configuration page against the released relay's captured serve -h.
resource: tools/docdrift/main.go
tags: [docs, drift, go]
timestamp: 2026-12-10T00:00:00Z
code_paths: [tools/docdrift/main.go, tools/docdrift/go.mod]
---
`tools/docdrift` is its own Go module (`github.com/Flockdeck/flockdeck-docs/tools/docdrift`, go 1.22, no dependencies). It never runs or downloads anything: it reads a captured help text, a docs page and an allowlist, and prints findings. It has one check, `relay`.

| Piece | Concept |
|---|---|
| Entry point | [docdrift command](/cli/docdrift.md) |
| `flockdeck-relay serve -h` and the configuration page | [relay parser](/packages/docdrift-relay-parser.md) |
| Allowlist loader | [allowlist loader](/packages/docdrift-allowlist.md) |
| Tests | [docdrift tests](/tools/docdrift-tests.md) |

The script that produces the help text sits beside it: [fetch-relay-help.sh](/cli/fetch-relay-help-sh.md). Workflows that run it: [Docs guards](/ci/docs-guards.md) on pull requests and [Docs drift](/ci/docs-drift.md) on a schedule.

Findings are sorted strings so a head run and a base run can be compared; `main.go` tests membership with `slices.Contains` from the standard library. `sortedKeys` in `relay.go` is generic. Generics need Go 1.18 and the `slices` package 1.21; the module asks for 1.22.
