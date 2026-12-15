---
type: CI Check
title: CI workflow
description: Checks the site files, builds the image, serves and tests it, then pushes it to GHCR.
resource: .github/workflows/ci.yml
tags: [ci, docker, nginx]
timestamp: 2026-12-10T00:00:00Z
code_paths: [.github/workflows/ci.yml, nginx.conf, Dockerfile]
---
Triggers: push to main, tags `v*`, and pull requests. Concurrency group per workflow and ref, cancel in progress. Permissions: `contents: read`, `packages: write`, `checks: read`. No configured secret; the push uses `GITHUB_TOKEN`.

## Job `check` ("Check the site"; not on tags)
- Presence: `index.html` and `docs.css` exist, `index.html` has a `<title>` and the word Flockdeck, `ide/install.html` and `self-hosting/overview.html` exist.
- Local links resolve: every `href` and `src` in every `*.html` must resolve to a repo file. External (`http:`, `https:`, `//`), `mailto:`, `data:` and fragment-only refs are skipped; `/x` is repo-root relative, other refs are relative to the page's directory; a trailing `/` means `index.html`.
- HTML parses: `xmllint --html --noout` on every page.

## Job `image` (pull requests, beside `check`, and tags; main builds no image)
1. On a tag, wait up to 15 minutes for the commit's "Check the site" from its push to main, and fail unless it passed.
1. Buildx; log in to GHCR unless PR.
2. Metadata, see [image tags](/build/image-tags.md).
3. Build into the runner's Docker (`load: true`, `push: false`) with GHA cache.
4. Run the image on port 8080 and assert:
   - `/` contains Flockdeck; `ide/install.html`, `self-hosting/overview.html` and `docs.css` return 200.
   - `/ide/` is the install page (it contains `>Install</h1>`).
   - `/app`, `/app/` and `/app/getting-started.html` each answer `301` to `/ide/install.html`.
   - `favicon.svg`, `favicon.ico` and `apple-touch-icon.png` have an `image/*` content type.
   - One loop over ten paths (`/`, `index.html`, `ide/`, `ide/install.html`, `self-hosting/overview.html`, `docs.css`, both favicons, `app/getting-started.html` and a nonexistent page) requires all five headers on each, `Cache-Control: no-cache` and the four [security headers](/security/nginx-response-headers.md), and fails if the `Server` header carries a digit.
   - The container log has no request lines ([no access log](/security/no-access-log.md)).
5. Push every tag, only after step 4 and only outside PRs ([gate](/security/push-after-check.md)).

Gotchas: [link check loop](/gotchas/link-check-subshell.md). Config: [nginx](/build/nginx-conf.md), [Dockerfile](/build/dockerfile.md). Triggers [Auto-tag](/ci/autotag.md).
