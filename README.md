# flockdeck-docs

The documentation site for [Flockdeck](https://github.com/Flockdeck/flockdeck),
served at [docs.flockdeck.ai](https://docs.flockdeck.ai).

Both sections are written here as Markdown, and `cmd/docgen` in the Flockdeck
repository turns them into HTML:

```sh
# from a checkout of github.com/Flockdeck/flockdeck, beside this one
go run ./cmd/docgen -out ../flockdeck-docs
```

Edit the Markdown, not the HTML: the next run overwrites it.

## Using Flockdeck (`ide/`, from `content/ide/`)

How to install and use Flockdeck. The pages are in the order of `ideOrder` in
`docgen`'s `main.go`. A page must be listed there, and a file that is present
but not listed fails the build. `content/ide/README.md` is for readers of this
repository and is not a page. A link from one page to another is written as
`page.md`, so it works on GitHub too, and `docgen` points it at `page.html`.
These pages are the only copy: Flockdeck's own `ide/docs` holds developer
documents only.

## Self-hosting (`self-hosting/`, from `content/self-hosting/`)

How to run the relay on your own infrastructure, in the order of
`selfHostOrder`, with the same rules.

## Everything else

`index.html`, the stylesheet, the fonts, the icons and the search come from
`cmd/docgen`'s embedded assets, with the same palette, type and prose rules as flockdeck-site
(flockdeck.ai). They are copied rather than linked across origins, because the
two sites are deployed separately. The stylesheet and the fonts are named for
their content, as `docs.<fingerprint>.css`, so nginx keeps them for a year, and
each regeneration removes the copies it replaced.

The pages have one script, `docs.<fingerprint>.js`, which runs the search box
in the header and the Copy button on each code block. The search reads
`search.<fingerprint>.json`, which `docgen` writes from the pages: one entry
for the text under each second- and third-level heading, with its page's
title, section and the heading's anchor. The script fetches the index from
this site the first time the box is used, and the search runs in the
browser.

`docgen` also gives a long page an "On this page" list of its sections under
its lede, and puts a line at the foot of every page naming the Flockdeck
release it was last updated with: the tag in `.docs-generated-from`.

## Keeping the docs current

`.docs-generated-from` records the flockdeck the pages were generated from, as
`<tag> <commit>`. To regenerate and update that stamp in one step:

```sh
tools/docdrift/generated.sh regenerate                  # from the latest release
tools/docdrift/generated.sh regenerate docs-gen-1.0.4   # or a named tag
```

That needs `go` and `gh`, and clones flockdeck itself.

Three guards check the docs against the code. The comparison is
`tools/docdrift`, a small Go program with its own tests, which the "Drift tool
tests" workflow (`docdrift-tests.yml`) runs on pull requests that change it.

| Guard | When | What it catches |
| --- | --- | --- |
| Generated files match (`docs-guards.yml`) | every pull request | A hand edit of `ide/*.html` or `self-hosting/*.html`, or `content/` changed without regenerating. It compares against the stamped flockdeck, not the newest release, so a flockdeck release cannot turn an unrelated pull request red. |
| Relay flags are documented (`relay-flags.yml`) | pull requests that change `configuration.md` or `tools/docdrift` | The relay's `serve -h`, from the snapshot in `tools/docdrift/snapshot`, against `content/self-hosting/configuration.md`. Every flag is documented or listed in `tools/docdrift/allow-relay-flags.txt` with a reason, every documented flag exists, and stated defaults and env vars agree. It fails only on findings the pull request adds, and needs no credential. |
| Docs drift (`docs-drift.yml`) | daily, and on demand | The site behind the latest flockdeck release, or the snapshot or configuration page behind the latest relay. It keeps one tracking issue per check and closes it when the docs catch up. |

Branch protection requires `Check the site` and `Generated files match`, so
both run on every pull request. To make another guard required, add its job
name to branch protection and make its workflow run on every pull request.

### The relay snapshot

The relay image, `ghcr.io/flockdeck/flockdeck-relay`, is private: it is
licensed only under a separate agreement. This repository is public, so pull
requests do not read the image. They are checked against
`tools/docdrift/snapshot/relay-serve-help.txt`, the relay's `serve -h` at the
version in `snapshot/relay.version`.

The `relay` job of Docs drift compares that snapshot with the latest release.
It is the only thing that reads the image, and it runs only in
`Flockdeck/flockdeck-docs`, never in a fork. It is skipped until the
repository variable `RELAY_GHCR_READ_USER` is set. To turn it on:

1. Create a GitHub account for a bot and give it Read on the private
   `flockdeck-relay` package. The image stays private.
2. On that account, create a classic personal access token with only the
   `read:packages` scope. Fine-grained tokens cannot read packages.
3. In Settings, Environments, create `relay-release` with deployment branches
   limited to `main`, and add the token as its secret `RELAY_GHCR_READ_TOKEN`.
4. In Settings, Secrets and variables, Actions, add the repository variable
   `RELAY_GHCR_READ_USER` with the bot's username. This turns the job on.

When the credential stops working, the job opens the issue "Relay drift check
cannot read the relay image", ends green, and closes the issue on the next run
that can read the image. Any other failure stays red. When the snapshot is
behind the latest release it opens "Relay flag snapshot is behind
flockdeck-relay vX" with the flag diff, and when `configuration.md` disagrees
with the latest release it opens "Docs disagree with flockdeck-relay vX".

To refresh the snapshot by hand, with `RELAY_GHCR_READ_USER` and
`RELAY_GHCR_READ_TOKEN` set:

```sh
tools/docdrift/refresh-relay-snapshot.sh            # or ... 0.2.69
```

Then fix or allowlist what `docdrift relay` reports, and commit the snapshot
with the docs.

Each allowlist entry needs a one-line reason, and the check fails when an
entry is no longer needed: the docs now cover the flag, or the flag is gone.
The top of each script in `tools/docdrift/` says how to run it by hand.

## How it is served

The site is deployed the same way as flockdeck-site, to the wost Kubernetes
cluster:

1. CI builds an image on every push. A tag like `v0.1.0` publishes
   `ghcr.io/flockdeck/flockdeck-docs:0.1.0`. The tag has no `v` because Flux's
   ImagePolicy matches bare semver.
2. Flux, watching this repository from `k8s-infra/flockdeck-docs`, sees the new
   tag, writes it into `deployment.yaml` and reconciles the cluster.
3. `terrawost/svc/flockdeck-docs` owns the `docs.flockdeck.ai` DNS record, the
   namespace and the registry pull secrets.

Merging to main deploys nothing by itself. The Auto-tag workflow
(`.github/workflows/autotag.yml`) tags main once CI has passed on a commit
that changes the site, and CI builds the tag into the deployed image.

The PR review workflows (`pr-review.yml`, then `pr-review-post.yml`) review
pull requests, including ones from forks, without giving the untrusted half
any secret.

## Licence

PolyForm Noncommercial, the same as Flockdeck; see [LICENSE](LICENSE). The
fonts (IBM Plex Sans, JetBrains Mono) keep their own licence, the SIL
Open Font License, beside them in `fonts/`.
