---
type: CI Check
title: Docs guards workflow
description: Pull-request jobs that test the drift tool, check generated pages, and check relay flags are documented.
resource: .github/workflows/docs-guards.yml
tags: [ci, drift, docs]
timestamp: 2026-12-10T00:00:00Z
code_paths: [.github/workflows/docs-guards.yml, tools/docdrift/main.go, tools/docdrift/generated.sh]
---
Trigger: `pull_request`. Read-only token, no secrets, so fork PRs run it. Concurrency cancels in-progress runs per ref. Actions are pinned to commit SHAs. Separate from [CI](/ci/ci.md), whose "Check the site" job is the one branch protection requires; adding a guard to the required checks is a settings change.

| Job (name) | Does |
|---|---|
| `tool-tests` (Drift tool tests) | `gofmt -l tools/docdrift` must be empty, `go vet ./...`, `go test ./...`, `bash -n` on each `tools/docdrift/*.sh` |
| `generated` (Generated files match) | `generated.sh check` with [GOTOOLCHAIN](/config/gotoolchain.md)=auto: regenerate from the stamped flockdeck and compare ([generated.sh](/cli/generated-sh.md)) |
| `relay-flags` (Relay flags are documented) | Fetch depth 2. Builds docdrift, prints the snapshot version, runs `docdrift relay` against the checked-in [snapshot](/data/relay-snapshot.md) and `content/self-hosting/configuration.md`, with the base's copy from `HEAD^1` as `-baseline-docs` when it exists |

Design: neither check may go red because flockdeck or the relay moved on while an unrelated PR sat open. `generated` compares against the stamp, not the newest release. `relay-flags` compares against the snapshot, because the relay image is private and a PR gets no credential, and fails only on findings the PR adds ([docdrift](/cli/docdrift.md)). The workflow's header comment says the same. A relay release that changes flags turns no PR red until the snapshot is refreshed; the scheduled [Docs drift](/ci/docs-drift.md) job opens the `relay-snapshot` issue for that. A `pull_request` checkout is a merge commit whose first parent is the base, hence `fetch-depth: 2` and `HEAD^1`.
