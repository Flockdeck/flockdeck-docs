# Requirements

What a self-hosted relay needs before you deploy it.

## Two hostnames, and DNS you control

The relay serves everything from the root of one hostname, for example
`relay.example.com`, not from a subpath of a site you already run. Point that
hostname's A/AAAA record at the relay itself (with its built-in ACME support)
or at a load balancer or reverse proxy in front of it.

The browser client needs an origin of its own, for example
`app.relay.example.com`, on separate static hosting. See [Connecting
desktops](connecting-desktops.html).

## TLS

The relay has to be reachable over HTTPS. There are three ways to get there,
covered in [Deploying the relay](deploying-the-relay.html):

- the relay's own ACME client, if your DNS record points straight at it;
- your own certificate and key, which the relay picks up again when the files
  are renewed; or
- a reverse proxy or load balancer in front of it that terminates TLS, with
  the relay behind it on plain HTTP.

Whichever you choose, WebSocket upgrades have to reach the relay, responses
must not be buffered, and an idle timeout in front of the relay has to be a
minute or more: desktops and devices both hold long-lived WebSocket
connections. The relay pings each desktop's connection every 30 seconds.

## Compute

One small Go process. In a container, set `-memory-limit` a little under the
container's own limit; see [Configuration](configuration.html).

## Storage

By default the relay keeps its state (accounts, desktops, join codes and
invites) in an embedded database file on disk, with no separate database
server. MySQL 8 or later works as well. See [Storage and
data](storage-and-data.html).

Either way, the data has to survive restarts and redeploys: losing it means
every desktop enrols again.

## Push notifications (optional)

For push notifications to paired phones and browsers, the relay needs a VAPID
key pair, which `flockdeck-relay vapid-keys` makes, and outbound HTTPS to the
browsers' push services. See [Configuration](configuration.html#push-notifications).

## What you don't need

No database migrations to run by hand, no message queue, no separate cache.
The relay runs as exactly one process.
