---
type: CI Check
title: Docs guards workflow
description: The pull-request job that checks generated pages, and the path-filtered workflows that test the drift tool and check relay flags are documented.
resource: .github/workflows/docs-guards.yml
tags: [ci, drift, docs]
timestamp: 2026-12-15T00:00:00Z
code_paths: [.github/workflows/docs-guards.yml, .github/workflows/docdrift-tests.yml, .github/workflows/relay-flags.yml, tools/docdrift/main.go, tools/docdrift/generated.sh]
---
Trigger: `pull_request`. Read-only token, no secrets, so fork PRs run it. Concurrency cancels in-progress runs per ref. Actions are pinned to commit SHAs. Separate from [CI](/ci/ci.md). Branch protection requires "Check the site" there and "Generated files match" here, so `docs-guards.yml` runs on every pull request. The other two guards are workflows of their own with path filters, so a pull request that changes neither the tool nor the configuration page runs neither.

| Workflow, job (name) | Runs on | Does |
|---|---|---|
| `docdrift-tests.yml`, `tool-tests` (Drift tool tests) | PRs changing `tools/docdrift/**` | `gofmt -l tools/docdrift` must be empty, `go vet ./...`, `go test ./...`, `bash -n` on each `tools/docdrift/*.sh` |
| `docs-guards.yml`, `generated` (Generated files match) | every PR | `generated.sh check` with [GOTOOLCHAIN](/config/gotoolchain.md)=auto: regenerate from the stamped flockdeck and compare ([generated.sh](/cli/generated-sh.md)) |
| `relay-flags.yml`, `relay-flags` (Relay flags are documented) | PRs changing `content/self-hosting/configuration.md` or `tools/docdrift/**` | Fetch depth 2. Builds docdrift, prints the snapshot version, runs `docdrift relay` against the checked-in [snapshot](/data/relay-snapshot.md) and `content/self-hosting/configuration.md`, with the base's copy from `HEAD^1` as `-baseline-docs` when it exists |

Design: neither check may go red because flockdeck or the relay moved on while an unrelated PR sat open. `generated` compares against the stamp, not the newest release. `relay-flags` compares against the snapshot, because the relay image is private and a PR gets no credential, and fails only on findings the PR adds ([docdrift](/cli/docdrift.md)). The workflow's header comment says the same. A relay release that changes flags turns no PR red until the snapshot is refreshed; the scheduled [Docs drift](/ci/docs-drift.md) job opens the `relay-snapshot` issue for that. A `pull_request` checkout is a merge commit whose first parent is the base, hence `fetch-depth: 2` and `HEAD^1`.
