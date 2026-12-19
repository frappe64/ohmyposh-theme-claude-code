# Claude Code status line

An [Oh My Posh](https://ohmyposh.dev) theme for the Claude Code status line. It shows the folder, git state,
model and effort, context usage, and the 5-hour and 7-day limits.

## Connect it

Needs Oh My Posh and a Nerd Font. In `~/.claude/settings.json`, with your own paths:

```json
"statusLine": {
  "type": "command",
  "command": "C:/path/to/oh-my-posh.exe claude --config C:/path/to/statusline.omp.json"
}
```

Claude Code reads the theme from that path, so edits show up on the next status line refresh.
If you move this folder, update the path.

## Preview it

Run `./preview.ps1` in PowerShell 7 to render the theme with every file in `samples/`, or
`./preview.ps1 -Name '*7d*'` for some of them. In the samples, `resets_at` is the number of seconds from now,
so the reset times never go stale.
