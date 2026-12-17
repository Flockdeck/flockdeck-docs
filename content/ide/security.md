# Security and encryption

Flockdeck listens on 127.0.0.1 only, and its page address carries an access
token. It opens no port to the network.

Remote devices connect through a relay. Terminal, file and git traffic is
encrypted end to end between the device and the machine. The relay sees which
devices connect and when. A device paired with a link can do nothing until its safety code has
been compared and it has been verified; see [pairing and roles](pairing.md).
A device paired by an emailed link joins as Watch, which can look but not
change anything, and every Owner device with push on and the desktop app are
told at once that it was added. To give it full control, use "Compare codes, then make
Owner..." in Settings, Devices, at the machine, or `flockdeck remote role` in
a terminal there: either compares its safety code before it becomes an Owner.
Pairing by email is on by default; `flockdeck remote email-pairing off`, or
"Allow pairing by email" in Settings, Devices, turns it off. See
[pairing by email](pairing.md#pairing-by-email).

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

Only a machine on the relay account can make a join code, remove another
machine or [delete the account](pairing.md#deleting-the-account). A paired
device cannot. Pointing a machine at another relay, client origin or join
code is refused inside Claude Code and Flockdeck's terminals, as pairing is.
Renaming a device checks that you are still an Owner when you rename it.

A [provider's](settings.md#providers) token is stored on the machine and
never sent back to a window or a device. A session on a provider other than
Anthropic starts without your Anthropic API key, sign-in token or custom
headers, so they never reach that server, and a project's or the user's
Claude Code settings cannot send it elsewhere. The Ollama or mlx-asm server
Flockdeck runs for a local provider listens on 127.0.0.1 only. Adding, changing,
removing and downloading for a provider are written to the audit log by the
provider's name.

Flockdeck removes tokens, keys, credentials in addresses, and join codes and
invites from what it writes: its log, its output, which a Linux service
keeps in the system journal, the audit log and the `flockdeck doctor`
report. Its data folder is open only to you, and on Windows to SYSTEM and
Administrators too; Flockdeck narrows a folder that others could read.

A name with characters that change text direction or are otherwise unseen
shows them as codes, such as `\u{202e}`, in the file tree, confirmations, the
rename dialog and notices, and a project named from its folder leaves them
out. A link in a terminal says on hover the address it opens, whatever its
text, and when it is not a web address, "Not a web address, so it does not
open".

If you run your own relay, [its security page](/self-hosting/security-and-privacy.html)
says what the relay holds and stores.
