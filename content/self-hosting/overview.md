# Self-hosting the Flockdeck relay

Flockdeck's remote access goes through a relay. By default that is the shared
relay at `remote.flockdeck.ai`, which Flockdeck runs. A company that wants
remote access to go only through its own infrastructure can run the relay
itself. That is Flockdeck Enterprise: the licensed, supported, self-hosted
relay, with single sign-on (see [Configuration](configuration.html#single-sign-on)).
It is listed on [flockdeck.ai](https://flockdeck.ai/#enterprise) as coming
soon.

This section is for a platform or ops team working out what self-hosting
involves: how the relay is deployed and configured, what it needs, and how
Flockdeck points at it. To run it in production, get in touch through
[flockdeck.ai](https://flockdeck.ai/#enterprise) for access and support.

## What the relay does

The relay is a single Go program. The Flockdeck host on each computer connects
out to it over a WebSocket and keeps that connection open, so nothing has to be
opened on that computer's network. A paired phone or browser connects to the
relay too, and the relay joins the two connections and copies bytes between
them. No port is opened on the computer's router, and no VPN is involved.

Terminal, file and git traffic is encrypted end to end between the device and
the host, with keys the relay never holds. The relay sees which devices connect
to which host, when, and how much they send. [Security and
privacy](security-and-privacy.html) has the details.

The browser client that phones and browsers run is not served by the relay. It
is static files on hosting of its own, and a self-hosted relay needs its own
copy; see [Connecting desktops](connecting-desktops.html).

Running it takes the skills for a small stateful Go service: a binary or a
container, a place to keep its data, and a certificate.

## What's on the following pages

- [Requirements](requirements.html): ports, TLS, DNS and storage.
- [Deploying the relay](deploying-the-relay.html): running it as a binary
  or a container, behind a reverse proxy, with your own certificate or with
  the relay's built-in ACME support.
- [Configuration](configuration.html): every flag and environment
  variable, in one table.
- [Storage and data](storage-and-data.html): the embedded database and the
  MySQL alternative.
- [Admin and invites](admin-and-invites.html): the local admin API,
  invites, and usage stats.
- [Connecting desktops](connecting-desktops.html): pointing Flockdeck at
  your relay instead of the shared one.
- [Security and privacy](security-and-privacy.html): what the relay can
  see, and what it can't.
- [Upgrading](upgrading.html): keeping a self-hosted relay current.
- [Troubleshooting](troubleshooting.html): the usual ways a first deploy
  goes wrong.
