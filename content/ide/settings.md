# Settings

Settings is the upper of the two icons at the bottom left. The lower one is the
terminal. Changes save at once and the host keeps them. A Watch device can only
read them.

| Section | What is there |
| --- | --- |
| Appearance, keys, terminal | Accent colour, shortcuts, the editor's fold markers, how long [local history](editor.md#local-history) keeps versions and how much space it takes, terminal font size, scrollback, cursor and screen reader mode. Theme, keymap and terminal font have one choice each. |
| Claude and API keys | The model for each project, whether to ask before a session starts a helper, the Claude Code sign-in and update, and API keys. |
| Notifications | Notices in the page and from the browser when a session waits. |
| Remote and account | Remote access, the relay, an optional join code or invite, a join code for another computer, pairing, your relay account and billing, and the [desktops on the account](pairing.md#desktops-on-your-account). |
| Devices | Paired devices and their roles. |
| Audit log | What paired devices did. |
| Updates | The version, "Check now", "Install a version", "Check once a day" and "Restart Flockdeck". At the computer only: "Detach" and "Quit". |
| Help and logs | This documentation, the version and the host's log. |

## Updates and restart

Nothing installs by itself. "Install and restart" downloads the update, checks
its signature and restarts. A restart stops every session, and you can resume
the conversations afterwards. "Wait until idle" restarts once no session is
working.

"Detach" closes the window and leaves sessions running. "Quit", then "Stop
every session and quit", stops the host and every session.
