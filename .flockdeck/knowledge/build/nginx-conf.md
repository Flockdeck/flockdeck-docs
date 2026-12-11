---
type: Build Step
title: nginx.conf
description: The site's single nginx server block: compression, headers set once for every location, no access log, and the /app redirect.
resource: nginx.conf
tags: [nginx, http]
timestamp: 2026-12-10T00:00:00Z
code_paths: [nginx.conf]
---
| Setting | Value |
|---|---|
| Listen | 80 on IPv4 and IPv6, `server_name localhost` |
| `server_tokens` | `off` |
| `access_log`, `log_not_found` | `off` |
| Root, index | `/usr/share/nginx/html`, `index.html` |
| gzip | on, `gzip_vary on`, min length 512; types css, plain text, svg, javascript |
| Server-level headers | `Cache-Control: no-cache` plus the four in [response headers](/security/nginx-response-headers.md), all with `always` |
| `location = /ide/` | `try_files /ide/install.html =404`, so `/ide/` is the install page |
| `location ~ ^/app(/.*)?$` | `return 301 /ide/install.html` (a path: `absolute_redirect off` is set for the server) |
| `error_page` | 500, 502, 503, 504 to `/50x.html` |

The `add_header` lines sit at server level, so both locations inherit them. A location with an `add_header` of its own would inherit none of them, and neither location has one. `/app`, `/app/` and anything under them go to the install page, so old links to the desktop app's pages still land somewhere. The redirect names a path and not a host, so it is right behind the ingress.

Caching: nothing is served under a fingerprinted name, so every file is revalidated each use (`no-cache`; nginx's ETag turns an unchanged answer into a 304), and a visit after a deploy sees what was just published.

The [CI image check](/ci/ci.md) asserts all five headers on pages, assets, `/ide/`, an `/app/` redirect and a 404. See [no access log](/security/no-access-log.md).

Installed by [Dockerfile](/build/dockerfile.md).
