#!/usr/bin/env bash
# Everything to do with the generated half of the site.
#
#   generated.sh regenerate [TAG]   regenerate the site in place from flockdeck
#                                   TAG (default: latest release) and record
#                                   it in .docs-generated-from
#   generated.sh check              the checked-in generated files are exactly
#                                   what the stamped flockdeck version makes
#                                   (fails on hand edits and on content/*.md
#                                   changes nobody regenerated for)
#   generated.sh upstream REPORT    regenerate from flockdeck's LATEST release
#                                   into a scratch copy and write REPORT: empty
#                                   when the site is current, else the pages
#                                   that would change. Always exits 0 if it ran.
#
# cmd/docgen in Flockdeck/flockdeck makes the site's ide/ and self-hosting/
# pages from content/. .docs-generated-from is "<tag> <commit>" of the
# flockdeck the checked-in pages came from. check compares against that, not
# the newest release, so a flockdeck release cannot turn an unrelated docs PR
# red; upstream asks about the newest release, on a schedule.
#
# check and upstream read the committed tree (git archive HEAD), as CI sees it.
# docgen reads the tag in .docs-generated-from for the release each page says
# it was last updated with, so the stamp is written before docgen runs.
set -euo pipefail

repo=Flockdeck/flockdeck
root=$(git rev-parse --show-toplevel)
stamp="$root/.docs-generated-from"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

latest_tag() { gh release view --repo "$repo" --json tagName --jq .tagName; }

# fetch_flockdeck TAG [SHA]: clone flockdeck at TAG into $work/flockdeck,
# refusing if the tag no longer points at SHA (a moved tag is not the
# version that was stamped).
fetch_flockdeck() {
  git -c advice.detachedHead=false -c core.autocrlf=false clone -q --depth 1 --branch "$1" "https://github.com/${repo}.git" "$work/flockdeck" >&2
  local sha
  sha=$(git -C "$work/flockdeck" rev-parse HEAD)
  if [ -n "${2:-}" ] && [ "$sha" != "$2" ]; then
    echo "flockdeck $1 is now $sha, but $stamp says it was generated from $2." >&2
    echo "A release tag was moved. Regenerate with: tools/docdrift/generated.sh regenerate $1" >&2
    exit 1
  fi
  echo "$sha"
}

# generate OUT: run docgen from the fetched flockdeck into OUT, which already
# holds the docs repo's tree (docgen reads content/ from it).
generate() {
  (cd "$work/flockdeck" && go run ./cmd/docgen -out "$1" >&2)
}

# committed_tree DIR: the committed tree, extracted into DIR.
committed_tree() {
  mkdir -p "$1"
  git -C "$root" -c core.autocrlf=false archive HEAD | tar -x -C "$1"
}

# scratch_copy: the committed tree, minus the pages docgen writes, so a page
# docgen no longer makes is a difference rather than a leftover.
scratch_copy() {
  committed_tree "$work/site"
  rm -rf "$work/site/self-hosting" "$work/site/ide"
}

# changed_pages: list what differs between the committed tree and $work/site.
changed_pages() {
  local orig="$work/orig"
  committed_tree "$orig"
  diff -rq "$orig" "$work/site" | sed -E \
    -e "s#^Files $orig/(.*) and $work/site/.* differ\$#changed: \1#" \
    -e "s#^Only in $orig/?(.*): (.*)\$#only in the repo (docgen no longer makes it): \1/\2#" \
    -e "s#^Only in $work/site/?(.*): (.*)\$#missing from the repo (docgen makes it): \1/\2#" \
    -e 's#: /#: #' || true
}

case "${1:-}" in
regenerate)
  tag=${2:-$(latest_tag)}
  sha=$(fetch_flockdeck "$tag")
  # Move the old pages aside, so a docgen failure leaves the tree as it was.
  mkdir "$work/old"
  for d in self-hosting ide; do
    if [ -d "$root/$d" ]; then mv "$root/$d" "$work/old/$d"; fi
  done
  if [ -f "$stamp" ]; then cp "$stamp" "$work/old/stamp"; fi
  printf '%s %s\n' "$tag" "$sha" >"$stamp"
  if ! generate "$root"; then
    echo "docgen failed; restoring self-hosting/, ide/ and the stamp as they were" >&2
    rm -rf "$root/self-hosting" "$root/ide"
    for d in self-hosting ide; do
      if [ -d "$work/old/$d" ]; then mv "$work/old/$d" "$root/$d"; fi
    done
    if [ -f "$work/old/stamp" ]; then mv "$work/old/stamp" "$stamp"; else rm -f "$stamp"; fi
    exit 1
  fi
  echo "regenerated from flockdeck $tag ($sha); review with git diff, then commit .docs-generated-from with it"
  ;;

check)
  [ -f "$stamp" ] || { echo "$stamp is missing: it records which flockdeck the generated pages came from (see README)" >&2; exit 1; }
  read -r tag sha <<<"$(tr -d "[:cntrl:]" <"$stamp")"
  [ -n "$tag" ] && [ -n "$sha" ] || { echo "$stamp should read '<tag> <commit>', e.g. 'docs-gen-1.0.4 8f29878...'" >&2; exit 1; }
  fetch_flockdeck "$tag" "$sha" >/dev/null
  scratch_copy
  generate "$work/site"
  changes=$(changed_pages)
  if [ -n "$changes" ]; then
    echo "The checked-in generated files are not what flockdeck $tag generates:" >&2
    echo "$changes" >&2
    echo >&2
    echo "Either a generated page was edited by hand, or content/self-hosting/*.md, content/ide/*.md (or the docs stamp) changed" >&2
    echo "without regenerating. Fix with: tools/docdrift/generated.sh regenerate $tag" >&2
    echo "and commit the result. Do not edit self-hosting/*.html or ide/*.html directly." >&2
    exit 1
  fi
  echo "generated files match flockdeck $tag"
  ;;

upstream)
  report=${2:?usage: generated.sh upstream REPORT}
  # A missing or empty stamp reads as "unknown", not as an empty version.
  stamped=
  if [ -f "$stamp" ]; then read -r stamped _ <<<"$(tr -d "[:cntrl:]" <"$stamp")"; fi
  [ -n "$stamped" ] || stamped=unknown
  tag=$(latest_tag)
  sha=$(fetch_flockdeck "$tag")
  scratch_copy
  # docgen reads the newest tag from the stamp; the committed stamp goes back
  # afterwards, so the report lists pages, not the stamp.
  cp "$work/site/.docs-generated-from" "$work/stamp" 2>/dev/null || true
  printf '%s %s\n' "$tag" "$sha" >"$work/site/.docs-generated-from"
  generate "$work/site"
  if [ -f "$work/stamp" ]; then mv "$work/stamp" "$work/site/.docs-generated-from"; else rm -f "$work/site/.docs-generated-from"; fi
  changed_pages >"$report"
  printf '%s\n' "$tag" >"${report}.latest"
  printf '%s\n' "$stamped" >"${report}.stamped"
  if [ -s "$report" ]; then
    echo "docs are behind flockdeck $tag (generated from $stamped):"
    cat "$report"
  else
    echo "docs are current with flockdeck $tag"
  fi
  ;;

*)
  sed -n '2,14p' "$0" >&2
  exit 2
  ;;
esac
