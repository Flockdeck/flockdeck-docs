# Release notes for v1.0.3

This release lets you subscribe from Flockdeck 1.0. It updates v1.0.2 and
earlier versions as usual, v0.9.4 included. If you are coming from v0.9.4,
read [the v1.0.0 notes](https://github.com/Flockdeck/flockdeck/releases/tag/v1.0.0)
and [updating from the desktop app](updating.md) too.

## What changed

- The Billing button in Settings, "Remote and account" opens the subscribe
  page, or your billing page if you already subscribe. On the computer
  Flockdeck runs on, it opens in your browser. On a paired phone or browser, it
  opens in a new tab there. Before, it opened a page on the relay that needs a
  browser paired with the relay, which 1.0 does not set up. The account,
  sign-in and email invite pages are still the relay's and still need one.
- Each press asks the relay for a new link, which works once, within ten
  minutes. The audit log records that a link was asked for, but not the link.

On a relay with no billing, such as one your company runs, the button opens the
relay's own page as before and says why.
