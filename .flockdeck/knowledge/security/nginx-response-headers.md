---
type: Security Boundary
title: Response headers
description: The five headers nginx adds to every answer at server level, and how CI checks them.
resource: nginx.conf
tags: [nginx, headers]
timestamp: 2026-12-10T00:00:00Z
code_paths: [nginx.conf, .github/workflows/ci.yml]
---
Set once at server level in [nginx.conf](/build/nginx-conf.md), each with `always` so errors and redirects carry them too:

| Header | Value |
|---|---|
| `Cache-Control` | `no-cache` |
| `Strict-Transport-Security` | `max-age=31536000` |
| `X-Content-Type-Options` | `nosniff` |
| `Referrer-Policy` | `strict-origin-when-cross-origin` |
| `X-Frame-Options` | `DENY` |

The `/ide/` location (`try_files`) and the `/app` redirect set no `add_header` of their own, so they inherit all five. Adding one to a location would drop the inherited set there.

`server_tokens off` hides the nginx version. No Content-Security-Policy is set.

The `image` job of [CI](/ci/ci.md) checks all five in one loop over ten paths: `/`, `index.html`, `ide/`, `ide/install.html`, `self-hosting/overview.html`, `docs.css`, `favicon.ico`, `favicon.svg`, `app/getting-started.html` (a 301) and a nonexistent page. It fails if any answer lacks an exact header line (case-insensitive, whole line) or if the `Server` header contains a digit.
