# Neon Dusk

A Synthwave-colored [Oh My Posh](https://ohmyposh.dev) theme for the [Claude Code](https://code.claude.com) status line.

![Neon Dusk status line: folder, git branch, model and effort, context usage, 5-hour and 7-day limits](images/neon-dusk.png)

## What it shows

From left to right:

- **Folder:** the name of the current folder.
- **Git:** branch, upstream status, changed and staged files, and stashes.
- **Model:** the model name and effort level.
- **Context:** how much of the context window is used.
- **Limits:** 5-hour usage, the time it resets and the time left (hours:minutes), then 7-day usage. From 85% 7-day usage, its reset day and time appear too.

Context and limits turn yellow from 70% and red from 90%. For the limits, whichever of the two is higher sets the color.
The limits are hidden when Claude Code doesn't send them.

![The status line in its normal, warning, critical and 7-day reset states](images/neon-dusk-states.png)

## Install

You need:

- [Claude Code](https://code.claude.com)
- [Oh My Posh](https://ohmyposh.dev/docs/installation/windows) (tested with 33.4.2 on Windows)
- a [Nerd Font](https://www.nerdfonts.com) selected in your terminal, for the icons

**1. Download the theme** into your Claude Code folder.

Windows (PowerShell):

```powershell
curl.exe -fL -o "$HOME\.claude\neon-dusk.omp.json" https://raw.githubusercontent.com/frappe64/ohmyposh-theme-claude-code/main/neon-dusk.omp.json
```

macOS and Linux (not tested yet):

```sh
curl -fL -o ~/.claude/neon-dusk.omp.json https://raw.githubusercontent.com/frappe64/ohmyposh-theme-claude-code/main/neon-dusk.omp.json
```

**2. Add the status line** to `~/.claude/settings.json`, next to your other settings. If there is already a `statusLine`, replace it.

Windows, with your own user name and forward slashes:

```json
"statusLine": {
  "type": "command",
  "command": "oh-my-posh claude --config C:/Users/YOU/.claude/neon-dusk.omp.json"
}
```

macOS and Linux:

```json
"statusLine": {
  "type": "command",
  "command": "oh-my-posh claude --config ~/.claude/neon-dusk.omp.json"
}
```

The status line appears after your next message. If it stays empty, use the full path to `oh-my-posh` in `command`.

## Change it

Edit `neon-dusk.omp.json`. Changes show up the next time the status line refreshes.

- **Colors:** edit the `palette` block at the top. Segments refer to these colors by name, such as `p:git-bg`.
- **Warning levels:** change `70` and `90` in the `background_templates` of the context and limits segments. In the limits segment, also change `70` in `foreground_templates`.
- **7-day reset:** change `85` in the limits `template`. Use `0` to always show it.
- **Time format:** `15:04` is the 24-hour clock. Use `3:04 PM` for 12-hour.
- **Segments:** to remove one, delete its block from `segments`.

The [Oh My Posh docs](https://ohmyposh.dev/docs/segments/agents/claude) list everything the Claude segment can show.

### Preview your changes

Clone the repo and run this in PowerShell 7:

```powershell
./preview.ps1
./preview.ps1 -Name '*7d*'   # only the matching samples
```

It renders the theme with each file in `samples/`. There, `resets_at` is the number of seconds from now, so the reset times never go out of date.

## License

[MIT](LICENSE). This is an unofficial theme, not affiliated with Anthropic or Oh My Posh.
