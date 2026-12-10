---
type: File Format
title: Relay flag allowlist
description: A text file listing relay flags the configuration page leaves out on purpose, each with a reason.
resource: tools/docdrift/allow-relay-flags.txt
tags: [docs, drift]
timestamp: 2026-12-10T00:00:00Z
code_paths: [tools/docdrift/allow-relay-flags.txt, tools/docdrift/allow.go]
---
`tools/docdrift/allow-relay-flags.txt` lists relay flags such as `-billing-url` that `content/self-hosting/configuration.md` leaves out on purpose. It is the only allowlist.

Format, enforced by [the loader](/packages/docdrift-allowlist.md): one entry per line, name then whitespace (space or tab) then a one-line reason; `#` comments and blank lines allowed; no reason or a duplicate is an error.

Three conditions fail the check, so an entry cannot outlive its decision: a name with no reason, a name the docs now mention, a name the relay no longer has.

The file's header says its entries belong to the hosted service's plans (a trial, a subscription, a grace period before deletion), and that without `-billing-url` a relay enforces no plan. The six entries are `-billing-addr`, `-billing-url`, `-enforce-plans`, `-grace-length`, `-plan-names` and `-trial-length`.

Consumed by the [docdrift command](/cli/docdrift.md).
