# Security and encryption

The host listens on 127.0.0.1 only, and its page address carries an access
token. It opens no port to the network.

Remote devices connect through a relay. Terminal, file and git traffic is
encrypted end to end between the device and the host. The relay sees which
devices connect and when. A device can do nothing until its safety code has
been compared and it has been verified; see [pairing and roles](pairing.md).

An update is installed only when the release's checksum list carries a
signature the program already trusts.

Text pasted into a terminal keeps tabs and line breaks and drops every other
control character, so copied text cannot end the paste early and send keys to
the shell or to Claude. The same goes for text Flockdeck types into a session,
such as a review comment or a prompt from the phone.

Opening a project runs none of its commands. Run configurations are kept by
Flockdeck, never read from the repository. "Read limits from the status line",
under Usage, runs only the status line from your own Claude Code user
settings, never one a project's `.claude` settings name. Blame, comparing a
file with a branch, and listing what a helper changed run none of the
repository's own text conversion or filter programs.

Only a computer on the relay account can make a join code, remove another
desktop or [delete the account](pairing.md#deleting-the-account). A paired
device cannot.

The host removes tokens and keys from its log before writing it.

If you run your own relay, [its security page](/self-hosting/security-and-privacy.html)
says what the relay holds and stores.
