# Self-hosting the Flockdeck relay

Flockdeck's remote access goes through a relay. By default that is the shared
relay at `remote.flockdeck.ai`, which Flockdeck runs. A company that wants
remote access to go only through its own infrastructure can run the relay
itself. That is Flockdeck Enterprise: the licensed, supported, self-hosted
relay. To run it in production, get in touch through
[flockdeck.ai](https://flockdeck.ai/#enterprise) for access and support.

This section is for the platform or ops team that deploys it.

## What the relay does

The relay is a single Go program. The Flockdeck host on each computer connects
out to it over a WebSocket and keeps that connection open. A phone or browser
paired with that computer connects to the relay too, and the relay joins the
two connections and copies bytes between them. No port is opened on the
computer's router, and no VPN is involved.

Terminal, file and git traffic is encrypted end to end between the device and
the host, with keys the relay never holds. [Security and
privacy](security-and-privacy.html) has what the relay sees.

The browser client that phones and browsers run is static files on hosting of
its own, apart from the relay. A self-hosted relay needs its own copy; see
[Connecting desktops](connecting-desktops.html).

## What's on the following pages

- [Requirements](requirements.html): DNS, TLS and storage.
- [Deploying the relay](deploying-the-relay.html): as a binary, a container or
  a Helm chart, and the three ways to terminate TLS.
- [Configuration](configuration.html): every flag and environment variable.
- [Storage and data](storage-and-data.html): the embedded database, MySQL,
  and how long accounts are kept.
- [Admin and invites](admin-and-invites.html): the local admin API, invites,
  stats and deleting accounts.
- [Connecting desktops](connecting-desktops.html): the browser client, and
  pointing Flockdeck at your relay.
- [Security and privacy](security-and-privacy.html): what the relay can see
  and what it keeps.
- [Upgrading](upgrading.html): keeping a self-hosted relay current.
- [Troubleshooting](troubleshooting.html): common problems on a first deploy.
