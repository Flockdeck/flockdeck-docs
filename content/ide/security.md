# Security and encryption

The host listens on 127.0.0.1 only, and its page address carries an access
token. No port is opened to the network.

Remote devices connect through a relay. Terminal, file and git traffic is
encrypted end to end between the device and the host. The relay sees who connects
and when.

One limit matters: the relay serves the code the browser runs. A hostile or
compromised relay could change that code and read what the browser reads. The
safety code does not protect against this.

The encryption has had internal review only. It has not been audited by anyone
outside.

Updates are installed only when the release's checksum list carries a signature
the program already trusts. The programs themselves are not code signed.

The host's log has secrets removed before it is written. Read it before you
share it all the same.
