# Updating from the desktop app

Flockdeck 1.0 replaced the desktop app with a new program: an IDE for Claude
Code, with one host per user that you open in a desktop window, in a browser,
or from another device through the relay. It runs Claude Code only (2.1.269 or
later, with git) and does not have most of the old app's commands. The current
release is v1.0.3.

If your agents coordinate with `flockdeck msg` or `flockdeck task`, read
[Staying on v0.9.4](#staying-on-v094) before you update.

## How v0.9.x updates

An installed v0.9.x offers the new release the way it offers any release. Take
the app's own prompt, which applies the update when the app closes, or run:

```sh
flockdeck update
```

The old updater installs the `flockdeck` program and no desktop window, so the
first start after updating opens in your browser. Flockdeck then downloads the
window of the same release, checks its signature and checksum, and uses it from
the next start. If the download fails, it tries again on a later day and you
keep using the browser.

On Linux, a copy installed from the old `.deb` or `.rpm` cannot update itself.
Remove the `flockdeck` package and install `flockdeck-ide`, as in
[Install](install.md#linux).

## What moves across

- Your remote access account, with its plan and subscription. If the account is
  on a relay you run yourself, see
  [connecting to your relay](/self-hosting/connecting-desktops.html).
- Up to 10 of your most recently used projects. Archived projects and folders
  that no longer exist are left out.

## What does not

- Paired phones and browsers. [Pair each one again](pairing.md).
- Panes, tabs, groups, preferences, API keys and messages between agents. Set
  roles and API keys again in the app.
- The commands `msg`, `inbox`, `task`, `baton`, `spawn`, `team`, `close`,
  `pane-name`, `peer-name`, `recordings`, `agents`, `keys`, `knowledge`,
  `wake`, `helpers`, `mcp-server` and `acp-adapter`. Each one prints that it
  was removed in Flockdeck 1.0 and exits with code 2.

A session whose role may start helpers has the `spawn`, `wait` and `result`
tools, and a helper's answer goes back to the session that started it. There
are no messages between other sessions and no task board. The boards in your
projects (`.flockdeck/team/tasks.json`) stay where they are.

## Staying on v0.9.4

Team coordination between agents needs v0.9.4. Set `FLOCKDECK_UPDATE` to `off`
before it updates. On Windows:

```powershell
setx FLOCKDECK_UPDATE off
```

On Linux, add `export FLOCKDECK_UPDATE=off` to your shell profile. On macOS, an
app opened from the Dock does not read your shell profile;
`launchctl setenv FLOCKDECK_UPDATE off` sets it until you log out.

Then quit Flockdeck and start it again from a new terminal, or sign out and
back in, so that it sees the variable.

## Going back

1. Quit Flockdeck.
2. Set `FLOCKDECK_UPDATE=off` as above, or v0.9.4 will update again.
3. Install v0.9.4 from its
   [release page](https://github.com/Flockdeck/flockdeck/releases/tag/v0.9.4).

The IDE only reads the old app's folder and never changes it, so v0.9.4 starts
with the data it had.

## Where each keeps its data

| System | IDE | Old app |
| --- | --- | --- |
| Windows | `%APPDATA%\flockdeck-ide` | `%APPDATA%\flockdeck` |
| macOS | `~/Library/Application Support/flockdeck-ide` | `~/Library/Application Support/flockdeck` |
| Linux | `~/.config/flockdeck-ide` | `~/.config/flockdeck` |

On Linux, `$XDG_CONFIG_HOME` replaces `~/.config` when it is set.
