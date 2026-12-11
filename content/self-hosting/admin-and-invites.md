# Admin and invites

The relay has a small admin API, separate from the public one that computers
and devices use.

## The admin API

The admin API listens on `-admin-addr`, which defaults to loopback
(`127.0.0.1:8081`). Keep it there. Reach it from the same machine, over SSH
port forwarding, or from a sidecar in the same pod; don't put it behind a
public reverse proxy. The relay logs a warning if it is listening beyond
loopback.

It's authenticated with a token the relay writes to `admin.json` in the data
directory (`-data`) when it starts, and removes when it stops. Run the admin
commands (`invite`, `stats`, `plan`, `account`, `desktop` and `audit export`)
where they can read `-data`, for example `docker exec <container>
/flockdeck-relay invite -data /data`. Anyone who can read that file has full
admin access, so hold it as tightly as a root credential.

## Inviting a computer

If `-registration` is `invite` (see [Configuration](configuration.html)), a
new computer can't create an account until an admin issues an invite code:

```
flockdeck-relay invite -data /data -note "jane's laptop"
```

The command prints the code and the command that enrols a computer with it:

```
FLOCKDECK_REMOTE_INVITE=<code> flockdeck remote enable --relay https://relay.example.com --client-origin https://app.relay.example.com
```

Run that on the computer, or have the person enter the code under "Invite
(optional)" in Settings, "Remote and account". The code works once.

The `-note` is kept with the invite for your own records. The computer that
redeems the code doesn't see it.

## Usage stats

```
flockdeck-relay stats -data /data
```

prints the relay's version and uptime, then what it holds: accounts, desktops
and how many are connected, join codes waiting and invites unused, and how
many requests each limit has refused since it started. Refusals piling up on
every limit at once usually mean a proxy is making every client look like one
address; see [Troubleshooting](troubleshooting.html#rate-limiting).

## Desktops

```
flockdeck-relay desktop list -data /data -email sam@example.com
flockdeck-relay desktop remove -data /data DESKTOP
```

`desktop list` takes an account id or `-email`, and prints each desktop's id,
name, when it was last seen and what enrolled it. `desktop remove` removes one
desktop and closes its connection; `-cascade` also removes the desktops it
enrolled. That computer loses remote access until it joins again with a join
code.

On a computer, `flockdeck remote disable` turns remote access off. It stays
enrolled, keeps its paired devices, and shows as offline.

## Deleting accounts

The relay deletes an account once nothing on it has been used for
`-account-retention` (see [Storage and
data](storage-and-data.html#how-long-accounts-are-kept)). To delete one
yourself:

```
flockdeck-relay account delete -data /data -email sam@example.com
flockdeck-relay account delete -data /data -email sam@example.com -apply -export sam.json
```

Without `-apply` it is a dry run that says what would go. `-apply` needs
`-export`, which writes the account's rows out first; the account is deleted
only after that. An account with a subscription is refused unless you give
`-force`, since deleting does not cancel a subscription.

Inside a container, a file named with `-export FILE` is written inside the
container, and a restart loses it. Give `-export - -confirm-exported` instead,
which writes the export to standard output, and redirect that to a file on
your own machine:

```
kubectl exec deploy/relay-flockdeck-relay -- /flockdeck-relay account delete -data /data ACCOUNT -apply -export - -confirm-exported > rows.json
```

Check that `rows.json` is not empty and parses as JSON before you rely on it.

## Exporting the audit log

```
flockdeck-relay audit export -data /data -format csv -o audit.csv
```

`-format` is `csv` (the default) or `json`. `-since` and `-until` bound it by
a date (`2026-09-01`) or a time (`2026-09-01T09:00:00Z`). Without `-o` it
writes to standard output. It works on a relay running without `-audit` too,
and writes what was kept before.
