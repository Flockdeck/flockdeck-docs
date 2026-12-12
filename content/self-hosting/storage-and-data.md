# Storage and data

The relay keeps accounts, desktops (name, when last seen, and which join code
enrolled each one), join codes and invites not yet used (as hashes, with the
admin's note on an invite), and hashes of every credential. Some settings add
more: with `-audit`, the audit log (with addresses under `-audit-ip`); with
verified registration, each account's verified email. Nothing that passes
through the relay is stored.

Each account also has one stored time, when anything on it was last used. The
relay uses it to decide when to delete an account nobody uses.

## How long accounts are kept

An account outlives its desktops. Removing the last one leaves the account,
and a desktop can join it again with a join code, or by enrolling with the same
verified email address.

The relay deletes an account, with its desktops and codes, in two ways:

- Retention. Once an hour, the relay deletes each account that has not been
  used for `-account-retention` (90 days by default) and has no subscription.
  `0` keeps accounts for good. Use is a desktop connecting, a registration, a
  join, or a desktop being removed. The relay logs how many accounts and
  desktops it deleted, never an id or an address, and with `-audit` it records
  an `account.deleted` event for each.
- You, with `flockdeck-relay account delete`, described in [Admin and
  invites](admin-and-invites.html#deleting-accounts).

Its owner can also delete it from a desktop on it. On a relay with
`-require-verified-registration`, every deletion, whichever way it happens,
is followed by one email to the account's address: why it was deleted, the
names of the desktops that went with it, and that turning remote access on
makes a new account. It has no links, it goes out once the deletion has
committed, and the relay keeps no copy of the address afterwards.

A desktop that registered and never connected is removed after 7 days, and only
the desktop. A desktop that has connected is never removed for being quiet.

## The embedded database

By default the relay keeps a single database file, `relay.db`, in the `-data`
directory, with no separate database server and no migrations to run by hand.
For one relay process with one volume, this is all the storage it needs.

## MySQL

For a deployment that wants the relay's state in a database it already runs,
set `-database` (or `FLOCKDECK_RELAY_DATABASE_URL`) to a MySQL 8 or later DSN.
`-data` is still used, for the admin credentials and ACME certificates. Use
`-database-ca` (or `FLOCKDECK_RELAY_DATABASE_CA`) when the database's
certificate is signed by a CA of its own. The relay creates and updates its
own tables on start, so its database user needs to be able to create and
alter tables.

`/readyz` answers only while the database does.

## Backing it up

With the embedded database, `backup` copies it while the relay runs, as one
moment saw it, and says what the copy holds:

```
flockdeck-relay backup -data /data -o /backups/relay-2026-12-11.db
```

```
wrote /backups/relay-2026-12-11.db: 1.2 MB, 40 accounts, 52 desktops, 1180 audit events
```

The copy holds the records the relay has at that moment, and nothing of an
account deleted before it. The relay builds it in the data directory first
and removes it once it has gone out, so the directory needs room for a second
copy of the data while a backup runs.

`-o -` writes the copy to standard output, for `docker exec` or
`kubectl exec`. Each backup is recorded in the audit log. Keep the copies as
safe as the data directory: they hold the hashes of every desktop's token.
Run it on a schedule, for example from cron or a Kubernetes CronJob that can
reach `-data`.

With MySQL, back the database up with its own tools, such as `mysqldump`.

Losing the database means every desktop enrols again and every device pairs
again. Agents and conversations are unaffected: none of that is kept by the
relay.

## Restoring a backup

Stop the relay, then:

```
flockdeck-relay restore -data /data /backups/relay-2026-12-11.db
```

`restore` checks that the file is a relay database, refuses while a relay
has the directory's database open, and keeps the database it replaces as
`relay.db.before-restore-<time>`. Start the relay again afterwards. A desktop
that enrolled after the backup was taken enrols again.

### Desktop tokens

By default `restore` revokes every desktop's token in the copy, since the
backup may hold the token of a desktop removed after it was taken, and says
how many it revoked:

```
revoked 52 desktop tokens: each desktop signs in again when remote access is turned on there
```

Accounts, plans and email addresses stay. A desktop on Flockdeck v1.0.14 or
later signs in again by itself when the relay refuses its token. On a relay
with `-require-verified-registration` it shows "Sign in again to reach
*name* from your devices", with a Sign in again button that opens the email
step in Settings; once its owner confirms the address, it is back on the same
account. Its paired phones and browsers keep retrying, every 30 seconds after
the first two minutes, and reconnect by themselves once it is back, without
pairing again.

Restore with `-keep-desktop-tokens` to keep the tokens, and every desktop
reconnects by itself:

```
flockdeck-relay restore -data /data -keep-desktop-tokens /backups/relay-2026-12-11.db
```

Use it when the backup was taken after the last desktop was removed, and on a
relay without `-require-verified-registration`, where a desktop that signs in
again can't be matched to its account and gets a new one.

## Moving between them

There's no tool to copy the state between the embedded database and MySQL.
Moving from one to the other starts an empty relay, and every desktop enrols
again.
