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
commands (`invite`, `stats`, `plan`, `account`, `desktop`, `audit export` and
`backup`)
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

## Metrics

`GET /metrics` on the admin API gives the same figures, and more, in the
Prometheus text format, for your monitoring to scrape. It takes the admin
token as a bearer token. The metrics are counts and sizes, with no account,
desktop or address in them, so a scrape needs no `X-Admin-Actor` header and
is not recorded in the audit log.

| Metric | What it is |
| --- | --- |
| `flockdeck_relay_build_info{version}` | 1, labelled with the running version |
| `flockdeck_relay_start_time_seconds` | When the relay started |
| `flockdeck_relay_store_up` | 1 while the database answers the scrape's ping, 0 when it does not |
| `flockdeck_relay_store_ping_seconds` | How long that ping took |
| `flockdeck_relay_accounts`, `_desktops`, `_join_codes`, `_invites` | What the database holds. Left out while it does not answer. |
| `flockdeck_relay_accounts_by_plan{plan}` | Accounts by plan, with `-enforce-plans` |
| `flockdeck_relay_desktops_connected` | Desktops connected now |
| `flockdeck_relay_tunnels{state}` | Device connections now: `waiting` for their desktop, or `open` |
| `flockdeck_relay_tunnels_opened_total` | Device connections opened since the relay started |
| `flockdeck_relay_routes{kind}` | Ways to a desktop held now: a `device` route for each device paired with a desktop, kept while the desktop is offline, and a `rendezvous` for each desktop waiting for a device to pair, until it expires |
| `flockdeck_relay_tunnel_messages_total{to}`, `_tunnel_bytes_total{to}` | Messages and encrypted bytes carried, `to` the `desktop` or the `device` |
| `flockdeck_relay_refused_total{limit}` | Requests each limit refused |
| `flockdeck_relay_mail_total{result}` | Emails handed to the mail service, `sent` or `failed` |
| `flockdeck_relay_goroutines`, `flockdeck_relay_heap_bytes` | The process's goroutines and heap in use |

A Prometheus scrape job for it, with the token in a file:

```yaml
scrape_configs:
  - job_name: flockdeck-relay
    authorization:
      credentials_file: /etc/prometheus/flockdeck-relay-admin-token
    static_configs:
      - targets: ["127.0.0.1:8081"]
```

Alerts worth having: `flockdeck_relay_store_up == 0`, a rise in
`flockdeck_relay_mail_total{result="failed"}` on a relay that verifies email,
and `flockdeck_relay_refused_total` climbing on every limit at once.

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
`-force`, since deleting does not cancel a subscription. On a relay with
`-require-verified-registration`, the account's address is then emailed that
the account was deleted, with the names of its desktops.

Inside a container, a file named with `-export FILE` is written inside the
container, and a restart loses it. Give `-export - -confirm-exported` instead,
which writes the export to standard output, and redirect that to a file on
your own machine:

```
kubectl exec deploy/relay -- /flockdeck-relay account delete ACCOUNT -apply -export - -confirm-exported > rows.json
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

## Reading the audit log

`GET /audit` on the admin API reads the log a page at a time, as JSON:
`{enabled, events, next, previous}`. Like the other admin requests, it takes
the admin token as a bearer token and names who is asking in the
`X-Admin-Actor` header:

```
curl -H "Authorization: Bearer $TOKEN" -H "X-Admin-Actor: sam" \
  "http://127.0.0.1:8081/audit?event=desktop.removed&limit=100"
```

| Parameter | What it does |
| --- | --- |
| `since`, `until` | Events from this time and before that one, as RFC 3339 |
| `account` | One account's events |
| `event` | Only events of this kind, such as `desktop.removed`. Give it more than once for several kinds. A kind the log never records is refused with 400, and the message lists the kinds. |
| `limit` | Events a page, from 1 to 1000. 1000 when left out. |
| `order` | `oldest` first, the default, or `newest` first |
| `after` | The page that follows: pass the `next` of the page before |
| `before` | The page ahead: pass the `previous` of the page after. With `order=newest`, that is the newer events. |

`after` and `before` together are refused with 400. The filters apply before
the page is cut, so a page of one kind of event holds `limit` of them, and its
`next` and `previous` lead to more of the same. `next` is there when the page
that follows has events, and `previous` when the page ahead has. The first
page has no `previous`. A page read with `before` always has a `next`, which
leads back to where it was reached from.
