---
type: Gotcha
title: A changed help format fails the check instead of passing
description: The relay parser requires a known heading and returns an error when it or all flags are missing.
resource: tools/docdrift/relay.go
tags: [drift, parser]
timestamp: 2026-12-10T00:00:00Z
code_paths: [tools/docdrift/relay.go, tools/docdrift/relay_test.go]
---
The relay parser needs the line `Flags for serve:`. A missing heading, or zero flags, returns an error and [docdrift](/cli/docdrift.md) exits 2 (job red, no issue). An empty parse would otherwise report no findings and look like "all documented". Other parsing details that depend on the relay's current output:
- Usage lines are tab-indented after a two-space `-name` line (Go `flag` format); the help must reach the file with stderr merged (`2>&1`), as `fetch-relay-help.sh` does.
- Env var names are taken only from `FLOCKDECK_RELAY_*` names inside `(or ...)` groups.

See [relay parser](/packages/docdrift-relay-parser.md), [tests](/tools/docdrift-tests.md).
