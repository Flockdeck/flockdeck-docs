---
type: Security Boundary
title: Response headers
description: The six headers nginx adds to every answer at server level, and how CI checks them.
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
| `Content-Security-Policy` | `default-src 'none'; style-src 'self'; img-src 'self'; font-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'` |

The `/ide/` location (`try_files`) and the `/app` redirect set no `add_header` of their own, so they inherit all six. Adding one to a location would drop the inherited set there.

`server_tokens off` hides the nginx version, and `absolute_redirect off` makes every redirect name a path, so none sends a browser to `http://` behind the TLS proxy.

The pages have no script, no inline style and nothing from another host, which is all the policy allows. CI's check job step "Pages keep to the content policy" fails on a page or `docs.css` that breaks this.

The `image` job of [CI](/ci/ci.md) checks all six in one loop over ten paths: `/`, `index.html`, `ide/`, `ide/install.html`, `self-hosting/overview.html`, `docs.css`, `favicon.ico`, `favicon.svg`, `app/getting-started.html` (a 301) and a nonexistent page. It fails if any answer lacks an exact header line (case-insensitive, whole line) or if the `Server` header contains a digit.
