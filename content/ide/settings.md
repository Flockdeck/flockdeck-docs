# Settings

Settings is the top one of the icons at the bottom left, above Problems, TODO,
Bookmarks, Tests, Debug and the terminal. Ctrl+, (Cmd+, on a Mac) opens it too. Changes save at once and the host keeps them. A Watch device can only
read them.

"Search settings", above the list of sections, narrows the list to the
sections with a setting whose name has what you type, and names those
settings under each section. Enter opens the first.

| Section | What is there |
| --- | --- |
| General | Whether Flockdeck starts when you sign in, accent colour, shortcuts, the editor's fold markers, format on save for the project, terminal font size, scrollback, cursor and screen reader mode, how long [local history](editor.md#local-history) keeps versions and how much space it takes, and the [TODO](editor.md#todo) words. |
| Live templates | Your [live templates](editor.md#live-templates), and the editor's own. |
| Claude and API keys | The model for each project, whether to ask before a session starts a helper, the Claude Code sign-in and update, and API keys. |
| Notifications | Notices in the page and from the browser when a session waits or finishes its turn, and push to paired devices. |
| Remote and account | Remote access, the relay, an optional join code or invite, a join code for another desktop, pairing, your relay account and [billing](#billing), the [desktops on the account](pairing.md#desktops-on-your-account), and [deleting the account](pairing.md#deleting-the-account). |
| Devices | Paired devices and their roles. |
| Audit log | Changes to paired devices, and who made them. |
| Updates | The version, "Check now", "Install a version", "Check once a day" and "Restart Flockdeck". At the computer only: "Detach" and "Quit Flockdeck". |
| Help and logs | This documentation, the version and the host's log. |

## Billing

Billing is on the Plan row of "Remote and account" and below it. The row shows
the plan with its price and period. Under it is where the subscription stands,
with the card it is charged to:

| What it says | What to do |
| --- | --- |
| The trial ends on a date | Subscribe opens the subscribe page in your browser. |
| Renews on a date, for an amount | Manage billing opens the billing portal. |
| Ends on a date | Resume keeps the subscription. Remote access carries on until that date either way. |
| The last payment failed, and remote access carries on until a date | Update payment method opens the page that changes the card. |
| Remote access ended on a date | Subscribe. Unless you subscribe, the account and its desktops are deleted on the date it shows. |

"Switch to yearly", or "Switch to monthly", first shows what is charged now, or
credited to your account, and the amount and date of the next renewal. Nothing
changes until you press Switch.

"Cancel subscription" shows the date the subscription ends, and remote access
carries on until then. Resume takes the cancellation back before that date.
Switching, cancelling and resuming are recorded in the Audit log.

Receipts lists each payment with its date and amount. Download opens the
receipt in your browser.

At this computer, each of these pages opens in your browser. On a paired phone
or browser it opens in a new tab there. Each link works for a short time, so
press the button again for another visit.

## Updates and restart

Nothing installs by itself. "Install and restart" downloads the update, checks
its signature and restarts. A restart ends any turn in progress. When
Flockdeck is back, it starts the sessions and helpers that were running again,
one at a time, each resuming its conversation. "Wait until idle" restarts once
no session is working.

"Detach" closes the window and leaves sessions running. "Quit Flockdeck", then
"Quit", stops the host and its sessions. The sessions running then start again
the next time Flockdeck starts.

## Startup

"Start Flockdeck when you sign in", in General, is on from the first start. The
host then starts in the background, with no window, each time you sign in to
the computer, and the sessions that were running start again. Turning it off
removes the entry the system starts; `flockdeck autostart on|off|status` does
the same from a terminal. A paired device can turn it off, and only the
computer itself can turn it on.
