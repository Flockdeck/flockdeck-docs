# Storage and data

The relay keeps accounts, desktops (name, when last seen, and whose join code
or which verified email enrolled each one), join codes and invites not yet used (as hashes, with the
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

An account is deleted, with its desktops and codes, in three ways:

- Retention. Once an hour, the relay deletes each account that has not been
  used for `-account-retention` (90 days by default) and has no subscription.
  `0` keeps accounts for good. Use is a desktop connecting, a registration, a
  join, or a desktop being removed. The relay logs how many accounts and
  desktops it deleted, never an id or an address, and with `-audit` it records
  an `account.deleted` event for each.
- Its owner, from one of its desktops: Settings, "Remote and account",
  "Delete account", or `flockdeck remote delete-account`.
- You, with `flockdeck-relay account delete`, described in [Admin and
  invites](admin-and-invites.html#deleting-accounts).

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
own tables on start, so its database user needs to be able to create, alter
and drop tables.

`/readyz` answers only while the database does.

## Backing it up

Back up the volume, or the MySQL database with your usual process. Losing it
means every desktop enrols again and every device pairs again. Agents and
conversations are unaffected: none of that is kept by the relay.

## Moving between them

There's no tool to copy the state between the embedded database and MySQL.
Moving from one to the other starts an empty relay, and every desktop enrols
again.
