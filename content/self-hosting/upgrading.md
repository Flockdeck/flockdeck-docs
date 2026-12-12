# Upgrading

The relay is one process, and you don't migrate its database by hand: a newer
release updates its own tables when it starts. Changes to the schema only add
tables and columns, so the release before runs on the database a newer one
left behind, unless a release's notes say otherwise.

## Before an upgrade

Read the release notes of every release between the one you run and the one
you are moving to; each says whether it changes the database and anything you
have to do. Back up the state: a snapshot of the volume, or a copy of
`relay.db` taken while the relay is stopped; with MySQL, a dump of the
database. Check the relay is healthy now (`/readyz`, and `flockdeck-relay stats
-data /data`, noting how many desktops are connected), so anything wrong
afterwards is known to be new. The kit's upgrade guide, `docs/UPGRADING.md`,
has the steps for the Helm chart and for rolling back.

A value of `-account-retention` above 0 and under 24 hours is refused at
start, and the process exits with an error that names the flag.

## Binary installs

Build the new version as in [Deploying the
relay](deploying-the-relay.html#as-a-binary), stop the old process, replace
the binary and start it again. Never run two relays against the same data.

## Container deployments

Pin the image tag, so the relay is upgraded when you say so. Stop the old
relay before starting the new one (a recreate, not a rolling restart). A
restart drops every desktop's connection. Desktops, phones and browsers
reconnect by themselves within a few seconds of the new relay being ready, and
paired devices stay paired. A pairing link or QR code shown during the upgrade
keeps working for the rest of its 10 minutes once the desktop that made it has
reconnected. Agents on the computers keep running.

## Going back

Put the previous image or binary back: it ignores what it doesn't know. A
release whose notes say otherwise says what to do instead.

## Checking what's running

`flockdeck-relay version`, the first line of `flockdeck-relay stats`, and the
`version=` field in the relay's "relay listening" log line at startup all
give the version. `/healthz` and `/readyz` don't.
