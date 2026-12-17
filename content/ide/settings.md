# Settings

Settings is the top one of the icons at the bottom left, above Problems, TODO,
Bookmarks, Tests, Debug, Search and the terminal. Ctrl+, (Cmd+, on a Mac) opens it too. Changes save at once. Most settings
are the machine's, the same on every device. On a Watch device those pages
start with "You can see these settings for *machine*. Only an Owner device
can change them. To act from this device, make it an Owner: on *machine* or
an Owner device, open Settings > Devices and choose Make Owner." Notifications, the layout, and screen reader mode in
Terminal, are each device's own, and a Watch device changes them too.

"Search settings", above the list of sections, narrows the list to the
sections with a setting whose name has what you type, and lists each
setting found under its section as a link of its own, up to four, then how
many more. It finds a keyboard shortcut by its action too, such as Go to
symbol, and opens Keys on its row. It finds the names and headings each page
shows, and other words for a setting: theme finds Accent, keybindings finds
Keyboard shortcuts, and format on save finds the project's reformat setting.
It also finds a setting by what it does: blink finds the terminal's Cursor,
parameter names finds Inlay hints, lost phone finds Revoke, release notes
finds What's new, log out finds Sign-in, token finds API keys, disk space
finds Space for versions, and security finds the Audit log.
Pick a setting, or press Enter for the first, and the page opens on it, marks
it a moment and puts the focus on it. Within a page, the settings most people
change come first.

General, Editor, Terminal, Keys and Live templates say at the top that they
are kept for every project, and This project that it is kept for that project alone.
On General and Terminal, Layout and Screen reader mode say they are kept on
this device, so each device has its own. A setting chosen from a list marks
its default, such as "30 days (default)", so a changed one can be put back.
Each switch says "On by default." or "Off by default." after its hint, and
the default accent colour is marked "(default)".

General, Editor and Terminal each have "Restore this page's defaults", which
puts back the machine's settings the page shows and says "Defaults restored,
on every device that reaches *machine*.", with Undo. Each device's own
settings, the layout and screen reader mode, stay as they are.

| Section | What is there |
| --- | --- |
| General | The accent colour; resetting the layout; whether Flockdeck starts when you sign in; whether to ask before starting a session when memory is low; and how long [local history](editor.md#local-history) keeps versions and how much space it takes. |
| Editor | Fold markers, sticky lines and inlay hints; the [TODO](editor.md#todo) words; and where js-debug is. |
| Terminal | The terminal's font size, cursor, scrollback and screen reader mode. |
| Keys | The [keyboard shortcuts](keys.md). |
| This project | For the open project, kept by Flockdeck for every device: the [provider](#providers) for new sessions, the model for new sessions (Claude's own default is the model Claude Code picks for your account, or the one its own settings name, and sessions already running keep theirs), whether to ask before a session starts a helper, whether saving a file reformats it with the language server, and whether saving a file runs the latest tests again. With no project open, it has Open a project. |
| Live templates | Your [live templates](editor.md#live-templates), and the editor's own. |
| Claude and API keys | The Claude Code sign-in and update, and API keys. |
| Providers | The servers sessions can run on besides Anthropic: a local Ollama, or an Anthropic-compatible service. See [providers](#providers). |
| Notifications | Notices in the page and from the browser, or in the desktop app from the system, when a session waits, finishes its turn or may be stuck, or a helper finishes, and push to paired devices, including "Out of Claude usage" for a session that [ran out](sessions.md#when-claude-runs-out). "Notifications" in the status bar also lists the last 30 notices the window showed. With more than one project open, a notice names the project, such as "Docs in api asked a question". "Show session names in notifications", off by default, lets a browser or desktop notification name the session, such as "Docs is waiting", and never shows a prompt or a file's content; off, it says only that something needs you, as one on a locked screen should. Pushes to phones always say only that. In the desktop app, clicking a notification opens the session, and one shows while the window is not in front and with the window closed; a browser is reached only while Flockdeck is open in it. A browser or desktop notification that a session needs you closes once the session is answered, and a browser's "may be stuck" once the session works again, except the desktop app's on Windows, which stays until dismissed. |
| Remote and account | Remote access, an optional join code or invite, your relay account and billing, the [desktops on the account](pairing.md#desktops-on-your-account), a join code for another machine, [deleting the account](pairing.md#deleting-the-account), and at the end the relay, which you change only for one you host. |
| Devices | "Pair a device", paired devices and their roles, and whether a device can pair by email. |
| Audit log | What was done and by whom: pairing and device changes, remote access, updates, merges and branches, API keys, providers, roles, helpers, runs, tests and the debugger. Filter it by action. |
| Updates | The version, "Check now", "Check once a day", "Install a version" and "Restart Flockdeck". At the machine only, under "This machine": "Detach" and "Quit Flockdeck". |
| Help and logs | This documentation, the version, What's new, the Flockdeck log, with its last lines folded under "Last lines of the Flockdeck log", "Check this machine" and a link to install Flockdeck on another machine. |

## Providers

A provider is a server Claude Code runs against in place of Anthropic.
Sessions run on Anthropic, which is Claude Code as it is set up on the
machine, unless a session, its role or its project names another provider
(see [choose a provider](sessions.md#choose-a-provider)). Settings, Providers
lists them, with what each runs, its status, and Test, Download model, Edit
and Remove.... The list is the machine's, the same in every project and every
window, and changing it needs an Owner device.

To add one, choose a kind under Add and press Add provider...:

- Local (Ollama): a model on this machine. Flockdeck runs the Ollama server
  for it.
- mlx-asm (local): Qwen4-35B-A3B from a file on this Mac, served by an mlx-asm
  you built. Flockdeck runs mlx-asm for it.
- Anthropic-compatible service: any server that speaks Anthropic's Messages
  API, at an address you give.

Each provider has a name and a model, the model id its server knows. "List
the server's models", under Model, reads the models the server lists and
offers them as you type; it works once the provider is saved. Other variables
takes lines of `NAME=value` added to Claude Code's environment. A name starts
with `ANTHROPIC_` or `CLAUDE_CODE_`, or is `MAX_THINKING_TOKENS`,
`API_TIMEOUT_MS` or `DISABLE_TELEMETRY`. A name ending in `_TOKEN`, `_KEY` or
`_SECRET` is refused, as are the variables for the address and the sign-in:
those come from the provider's own fields.

Test makes the provider ready as a session would, then lets it go, and says
"Reachable" or why not, with the fix, and a screen reader hears it. Remove...
asks first; sessions running on the provider keep running, and its local
server stops once they end. Removing an Ollama provider ends its model's
download. A provider that a project or a role names is not
removed until they name another.

A provider's edit form says "Sessions started after you save use these
settings; running ones keep theirs until they restart." Flockdeck's Ollama
server starts again with its new settings once none of its sessions are
running.

### Add a local model with Ollama

1. Install Ollama on the machine that runs Flockdeck. Flockdeck finds the
   `ollama` program on the PATH, or on Windows where the Ollama installer
   puts it, and never installs it.
2. In Settings, Providers, choose "Local (Ollama)" under Add and press Add
   provider....
3. Type the model's name in Model, as ollama.com/library names it, with its
   size, such as `qwen3-coder:30b`. Pick a model that fits wholly in your GPU's memory at the
   context length you set, with room for its cache.
4. Save.
5. Press Download model. The status shows the download as it goes, such as
   "Downloading the model: 2.0 GB of 19.0 GB, about 17 minutes left"; the
   time left shows after about ten seconds, from the speed so far. Nothing
   is downloaded until you press it, and a Test or a session before then
   says the model is not downloaded.
6. Press Test. Flockdeck starts Ollama, loads the model, and says
   "Reachable" once it is ready.

Flockdeck runs its own `ollama serve` for each local provider, on
`127.0.0.1` at the provider's port, apart from the Ollama app's own server
on 11434, which a provider cannot use. The form has:

- Context length, in tokens, 65536 at first and 2048 to 1048576. Claude Code
  needs about 64k. A longer context takes more GPU memory.
- KV cache type: `q8_0` at first, `f16` or `q4_0`: how the context is kept
  in GPU memory. `q8_0` takes half the memory of `f16`, and `q4_0` a quarter,
  with answers a little less good.
- Parallel requests, 1 at first, up to 8. Each one holds its own cache in
  GPU memory; with 1, helpers on the same provider take turns.
- Stop the server after, 10m at first, up to 24h: how long the server runs
  after its last session ends, and how long Ollama keeps the model loaded
  between requests.
- Port, 11435 at first, 1024 to 65535. Two providers cannot share one.

The server starts with the first session on the provider, keeps one model
loaded, and stops once its sessions have ended and it has been idle for the
time set. The status line says what it is doing: "Stopped. It starts with
the first session.", "Starting Ollama...", "Downloading the model",
"Loading the model into GPU memory...", "Ready, using" and the GPU memory
the model takes, or "Not running:" and the reason.

A session on a local provider does not start, and the status says why and
what to do, when:

- Ollama is not installed. The status says to install it from ollama.com,
  as a link, and Download model stays off until it is. There is no need to
  restart Flockdeck afterwards: the next Test or session looks for it again;
- the model is not downloaded yet, or is downloading. Download model stays
  the main button until the model is there. A download that fails says to
  check the model name at ollama.com/library and the connection. If Ollama
  stops during the download, the status says "Ollama stopped before the
  download of *model* finished", with Ollama's last words, and a download
  that ends without finishing is not counted as done. A download under way
  when Flockdeck restarts, as for an update, goes on after the restart,
  unless the provider's model changed;
- the session uses a model of its own, other than the provider's, and that
  model is not downloaded. The status says "Download it with ollama pull
  *model*", as the Providers page downloads only the provider's model;
- Ollama already has another model loaded for the provider's other sessions.
  Ollama loads one model at a time, so rather than swap them every turn the
  session is refused with "Ollama is running *model* for this provider's
  other sessions and loads one model at a time", saying to use that model or
  end those sessions;
- the model does not fit wholly in GPU memory at the context length set.
  Flockdeck unloads it again and says "This model doesn't fit in GPU memory
  at this context length", with how much fit, and to lower the context
  length or choose a smaller model;
- less than 6 GB of the machine's memory is free. The status says to close
  programs that use a lot of memory;
- another program, or another Ollama provider, uses the port. The status
  says to choose another port in Settings > Providers.

After you change a provider's settings, its server keeps the old ones while
sessions run on it, and a new session is refused until they have ended. If the Ollama app has a model of its own loaded, the status
warns that both models are using GPU memory.

### Add a local model with mlx-asm

mlx-asm serves Qwen4-35B-A3B from a .gguf file on a Mac's GPU. Flockdeck
starts and stops it, and downloads neither mlx-asm nor a model for it:
Download model says "*name* runs the model file it was given; Flockdeck
downloads none for it".

1. Build mlx-asm from github.com/lintware/mlx-asm, and get a Qwen4-35B-A3B
   .gguf file onto the Mac.
2. In Settings, Providers, choose "mlx-asm (local)" under Add and press Add
   provider.... Other than on a Mac it says "mlx-asm serves models only on a
   Mac. Use it on a Mac, or add a Local (Ollama) provider."
3. Fill in the form:
   - mlx-asm program: the full path of the mlx-asm you built, in its
     checkout's build folder. Empty finds mlx-asm on PATH.
   - Model file: the full path of a Qwen4-35B-A3B .gguf file on the machine,
     the model mlx-asm serves; for a model in parts, its first part.
   - Draft model file, optional: a smaller draft model's .gguf file, which
     makes answers faster. Draft tokens, shown with one, is how many tokens it
     guesses at a time, 1 to 7; empty is 7.
   - 4-bit weights, off by default: about half the GPU memory, and faster.
   - Context length, and Stop the server after, as for Ollama.
   - Port: the port mlx-asm answers on, on the machine only; 11436 unless you
     change it.

   There is no address, token or model field: the model is the one mlx-asm
   serves. Save refuses a model that is not the full path of a .gguf file.
4. The list shows "mlx-asm (local), port 11436, *model file*", and Test says
   "Ready, serving qwen4-35b-a3b".

The status says "Starting mlx-asm and loading the model...", then "Ready",
or "Not running:" with the reason, each saying what to put right in Settings >
Providers:

- "mlx-asm is not installed on this machine": build it and give its path.
- "There is no mlx-asm program at *path*", or "There is no model file at
  *path*" (or draft model file).
- "mlx-asm's Metal shaders are not at *path*": give the path of the mlx-asm
  built in its checkout, such as `mlx-asm/build/mlx-asm`.
- "*file* is a *kind* model, and mlx-asm serves only Qwen4-35B-A3B
  (qwen4exp)", or "*file* names no architecture", or "mlx-asm cannot read
  *file*: it is not a GGUF file": give the path of a Qwen4-35B-A3B .gguf file.
- "mlx-asm stopped (exit status *N*)", with its last line.

Paths in your home folder show as `~`. After you change its settings,
running sessions keep the old ones until they restart, and mlx-asm starts
again with the new settings once none of its sessions are running.

### Add an Anthropic-compatible service

Choose "Anthropic-compatible service" under Add, then give:

- Address, without `/v1`, such as `http://127.0.0.1:8080`. Claude Code adds
  the rest.
- Model, the model id the server knows.
- Token, optional, sent to the server as a bearer token. It is stored on the
  machine and is not shown again. When you edit the provider, leave Token
  empty to keep it, or press "Remove the kept token". Changing the address,
  the models address or the other variables removes the kept token, since it
  was given for the old server; enter it again to keep using it.
- Models address, optional, where the server lists its models when not at
  `/v1/models`.

### What a session on another provider gets

A session on a provider other than Anthropic starts without Claude Code's
ways of signing in to Anthropic: `ANTHROPIC_API_KEY`,
`CLAUDE_CODE_OAUTH_TOKEN`, `ANTHROPIC_CUSTOM_HEADERS` and the cloud provider
settings are cleared, so your Anthropic key never reaches that server, and
the session doesn't need Claude Code signed in to Anthropic. Every model
Claude Code asks for, the main one, its subagents' and its background
calls', is the provider's model. Extended thinking is off and a reply is at
most 16000 tokens. A provider's other variables come last and can change
these.

Claude Code works best with a model built for tool use. How well a local
model calls tools, edits files and follows long instructions differs from
model to model, so try a model on a small task first. A conversation started
on Claude, continued on another model, is resumed as it is; if a model
cannot take it up, start a new session on that provider.

## Screen reader mode

"Screen reader mode", in Settings, Terminal, gives a screen reader the
terminals' text as lines it can read. While it is off, a screen reader on a
terminal hears "To have its output read, turn on Screen reader mode in
Settings, Terminal." The phone has the same switch under More, Settings. Each device keeps its own, so turning
it on for your screen reader changes nothing on another device. Before
v1.0.14 it was one setting for every device; Flockdeck drops the old setting
from its settings file the first time it starts.

Whatever this setting, when a session on screen starts waiting, finishes or
runs out of usage, a screen reader is told, with no notice drawn. Sessions
that do so together are told in one line.

## Updates and restart

When Updates cannot read the version, it says "Could not read the version and
updates", with the reason and Try again.

Nothing installs by itself. "Install and restart" downloads the update, checks
its signature and restarts. A restart ends any turn in progress. When
Flockdeck is back, it starts the sessions and helpers that were running again,
one at a time, each resuming its conversation. "Wait until idle" restarts once
no session is working, and meanwhile Updates says "Will restart when idle":
"Flockdeck restarts as soon as no session is working. Sessions waiting on you
do not hold it up." An update that fails says "Update failed" with the
reason: nothing was changed, this version keeps running, and if it fails
again the Flockdeck log, under Settings, Help and logs, says why. On the
phone, More's Update and restart row says "Not updated:" with the reason.

"Detach" closes the window and leaves sessions running. "Quit Flockdeck", then
"Quit", stops Flockdeck and its sessions. The sessions running then start again
the next time Flockdeck starts.

## What's new

After an update, the first window to connect on each device shows a notice
that Flockdeck is updated, with "Read" and "Dismiss". "Read" opens the notes
of the new version in a tab. The notice shows once for each version on each
device, and not at all on a first install. "What's new", in Help and logs,
opens the same notes at any time. On the phone they are under More, "What's
new".

A window left open through an update, when it is shown again, says
"Flockdeck was updated since this page opened. Reload to use the new
version." with Reload. A window that connects again to Flockdeck on a new
version says "Flockdeck was updated to *version*. Reload this window to use
the new version." It never reloads by itself, since you may be typing,
and it offers once for each page.

## Startup

"Start Flockdeck when you sign in", in General, is on from the first start. Flockdeck
then starts in the background, with no window, each time you sign in to
the machine, and the sessions that were running start again. Turning it off
removes the entry the system starts; `flockdeck autostart on|off|status` does
the same from a terminal. A paired Owner device can turn it off, and only the
machine itself can turn it on. [First run](first-run.md#start-at-sign-in)
says where each system keeps the entry.

## Check this machine

"Check this machine", in Help and logs, checks the machine as
`flockdeck doctor` does: Claude Code, git, Flockdeck, start at sign-in, the
relay, disk space, updates, and each project's folder and language servers.
Each line says OK, Warning or Problem, and what to do about each warning and
problem. [Troubleshooting](troubleshooting.md#check-this-machine) lists the
checks. A Watch device does not show it.
