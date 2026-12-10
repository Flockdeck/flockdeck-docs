---
type: Developer Tool
title: docdrift tests
description: Go unit tests for the relay help parser and comparer, plus a fixture of real help output.
resource: tools/docdrift/relay_test.go
tags: [tests, go]
timestamp: 2026-12-10T00:00:00Z
code_paths: [tools/docdrift/relay_test.go, tools/docdrift/testdata/relay-v0.2.50-serve-help.txt, tools/docdrift/snapshot/relay-serve-help.txt]
---
Run in CI by the `tool-tests` job of [Docs guards](/ci/docs-guards.md): `gofmt -l`, `go vet ./...`, `go test ./...`, and `bash -n` on each `tools/docdrift/*.sh`.

| File | Covers |
|---|---|
| `relay_test.go` | help parsing (including failing loudly on a changed format and single-letter bool flags), config page parsing, fenced blocks counting only `serve` flags, `canonDefault`, undocumented / removed / wrong-default / env findings, allowlist cases, `newFindings` and its keeping of allowlist findings, `loadAllow` requiring a reason and splitting on a tab, the checked-in [snapshot](/data/relay-snapshot.md) being well formed |
| `testdata/relay-v0.2.50-serve-help.txt` | Real captured relay help, used by the "real help against a complete page" test |

The "fails loudly" test is the guard against the check silently passing when the help format changes. Subject: [relay parser](/packages/docdrift-relay-parser.md).
