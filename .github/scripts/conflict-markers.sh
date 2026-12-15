#!/bin/sh
# Fails when a tracked page source in content/ or a generated page (*.html)
# holds a line git writes for a merge conflict. Run by the "Check the site"
# job in .github/workflows/ci.yml, and by hand from the repository's top:
#   sh .github/scripts/conflict-markers.sh
#
# A failed cherry-pick once left these in content/ide/release-notes.md, and
# docgen carried them into the HTML, where they show escaped. In content/ a
# marker opens a line: "<<<<<<< HEAD", ">>>>>>> 1a2b3c4 (subject)" or
# "||||||| base". In the HTML it is the same seven characters escaped, where
# docgen may have joined the line into a paragraph. A line of "=======" alone
# is a Markdown heading underline, so it is not looked for.
set -eu

found=0
if git grep -n -E '^(<<<<<<<|>>>>>>>|\|\|\|\|\|\|\|)( |$)' -- 'content/'; then
	found=1
fi
if git grep -n -E '(<<<<<<<|>>>>>>>|&lt;&lt;&lt;&lt;&lt;&lt;&lt;|&gt;&gt;&gt;&gt;&gt;&gt;&gt;)( |$|</)' -- '*.html'; then
	found=1
fi
if [ "$found" -ne 0 ]; then
	echo "The lines above are merge conflict markers. Resolve the conflict in content/, then regenerate." >&2
fi
exit "$found"
