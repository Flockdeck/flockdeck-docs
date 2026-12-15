#!/bin/sh
# Tests of conflict-markers.sh, against git repositories made here. Run by the
# "Check the site" job in .github/workflows/ci.yml before the check itself,
# and by hand: sh .github/scripts/conflict-markers_test.sh
set -eu

here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1

failures=0
# site NAME: a repository with a clean page source and page, in $work/NAME.
site() {
	mkdir -p "$work/$1/content/ide" "$work/$1/ide"
	git init -q "$work/$1"
	printf '# Release notes\n\nTitle\n=======\n\nRun `git merge` and look for <<<<<<< in the file.\n' > "$work/$1/content/ide/notes.md"
	printf '<p>Look for &lt;&lt;&lt;&lt;&lt;&lt;&lt;HEAD-like text in a sentence.</p>\n' > "$work/$1/ide/notes.html"
}
# track NAME: add every file, as git grep reads tracked files only.
track() { git -C "$work/$1" add -A; }
# expect NAME WANT: the script exits WANT (0 or 1) in the repository NAME.
expect() {
	if (cd "$work/$1" && sh "$here/conflict-markers.sh") > /dev/null 2>&1; then got=0; else got=1; fi
	if [ "$got" = "$2" ]; then printf 'ok   %s\n' "$1"; else
		printf 'FAIL %s: want exit %s, got %s\n' "$1" "$2" "$got"
		failures=$((failures + 1))
	fi
}

site clean
track clean
expect clean 0

site content-head
printf 'one\n<<<<<<< HEAD\nours\n=======\ntheirs\n>>>>>>> 793bc41 (Docs)\n' >> "$work/content-head/content/ide/notes.md"
track content-head
expect content-head 1

site content-bare
printf '>>>>>>>\n' >> "$work/content-bare/content/ide/notes.md"
track content-bare
expect content-bare 1

site content-base
printf '||||||| base\n' >> "$work/content-base/content/ide/notes.md"
track content-base
expect content-base 1

site html-joined
printf '<p>of repositories &lt;&lt;&lt;&lt;&lt;&lt;&lt; HEAD opens faster</p>\n' >> "$work/html-joined/ide/notes.html"
track html-joined
expect html-joined 1

site html-end
printf '<p>from v1.0.28. &gt;&gt;&gt;&gt;&gt;&gt;&gt;</p>\n' >> "$work/html-end/ide/notes.html"
track html-end
expect html-end 1

site untracked
track untracked
printf '<<<<<<< HEAD\n' > "$work/untracked/content/ide/scratch.md"
expect untracked 0

if [ "$failures" -ne 0 ]; then
	echo "$failures failed"
	exit 1
fi
echo "all passed"
