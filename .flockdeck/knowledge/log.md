# Update log

## 2026-12-10
* **Update**: Brought the bundle in line with the current code. The desktop drift check is gone, so the concepts for fetch-desktop-help.sh, DESKTOP_TAG, the desktop subcommand parser and the checksum-verified desktop download were deleted, along with the gotcha about the Docs guards header, which the workflow has since fixed. 64 concepts remain.
* **Update**: Generated pages are now in ide/ and self-hosting/, and /app/ is a 301 to /ide/install.html. nginx.conf sets Cache-Control and the four security headers once at server level, and CI checks all five on every path in one loop. The link check reads href and src only.
* **Update**: generated.sh has a committed_tree helper and regenerate calls generate, restoring the old pages if docgen fails. docdrift has only the relay mode and uses slices.Contains. The relay snapshot is 0.2.69. Nothing opens regeneration pull requests automatically.

## 2026-10-19
* **Creation**: Generated 69 concepts from the code of flockdeck-docs.
