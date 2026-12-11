# Phone

Open the pairing link on the phone and follow [pairing and roles](pairing.md).
On a narrow screen Flockdeck has its own layout, with tabs for Sessions, Start,
Review, Files and More. Sessions lists what needs you and opens each session's
terminal. On Review, tap a line's number in a diff to leave a comment for the
session, as described in [git and review](review.md#comments-for-a-session). A
device with the Watch role cannot answer or type.

A file opened from Files has two buttons at the top. Local history lists the
versions the host kept of it, as [local history](editor.md#local-history) does
on the computer. Git history lists the commits that changed it, with the same
branch picker as the [git log](review.md#git-log). What they open, such as a
commit or a diff, opens on top, and Back returns to the one before. A Watch
device can read both but cannot restore a version.

When the host runs on Windows with Claude Code 2.1.336 or later, you can answer
Claude's permission requests and questions from the phone. Answer within 10
minutes. After that the card says "Timed out", and you answer in the session's
terminal.
