# Security and encryption

The host listens on 127.0.0.1 only, and its page address carries an access
token. It opens no port to the network.

Remote devices connect through a relay. Terminal, file and git traffic is
encrypted end to end between the device and the host. The relay sees which
devices connect and when. A device can do nothing until its safety code has
been compared and it has been verified; see [pairing and roles](pairing.md).

An update is installed only when the release's checksum list carries a
signature the program already trusts.

The host removes tokens and keys from its log before writing it.

If you run your own relay, [its security page](/self-hosting/security-and-privacy.html)
says what the relay holds and stores.
