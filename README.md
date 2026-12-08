<p align="center"><img src="assets/social-preview.png" alt="conserve: a one-command token-saving mode for Claude Code on Sonnet." width="100%"></p>

# conserve

**A Claude Code skill and SessionStart hook that puts a session on a token budget with one command: short answers, line-range reads, delegated mechanical work, and a check before anything costly.**

conserve is a free Claude Code token-saving mode. `/conserve on` sets a flag file. A SessionStart hook reads the flag and injects a short set of rules into the session. It only applies to Sonnet sessions; on any other model it tells you to switch instead.

## Install (Claude Code)

1. Copy the skill:

```bash
mkdir -p ~/.claude/skills/conserve ~/.claude/hooks
cp SKILL.md ~/.claude/skills/conserve/SKILL.md
cp hooks/conserve-mode.sh ~/.claude/hooks/conserve-mode.sh
```

2. Add the hook to `~/.claude/settings.json`:

```json
{
  "hooks": {
    "SessionStart": [
      { "hooks": [ { "type": "command", "command": "bash ~/.claude/hooks/conserve-mode.sh" } ] }
    ]
  }
}
```

On Windows, run the hook with Git Bash, which Claude Code already uses for `bash`. Restart Claude Code. Without the hook the flag does nothing.

## Commands

| Command | Effect |
|---|---|
| `/conserve on` | Create `~/.claude/conserve.flag`; rules apply from the next session start |
| `/conserve off` | Delete the flag |
| `/conserve status` | Say whether the flag exists |

## What the rules say

- Think and decide on the main model; delegate execution to cheaper subagents.
- Shortest possible answers: no recaps, no tool-output echoes.
- Grep or read line ranges, never whole files, and never re-read a file already seen.
- Ask before costly work such as multi-agent runs or deep research.
- Tell the user once to run `/compact` when context grows large.

Edit the text inside `hooks/conserve-mode.sh` to change the rules.

## FAQ

**How do I make Claude Code use fewer tokens?**
Turn on conserve, keep answers short, read line ranges instead of whole files, and push mechanical work to a smaller model.

**Why Sonnet only?**
The rules assume a mid-tier model that delegates down. On other models the hook prints a one-line nudge to switch, and applies nothing.

**Does it change my CLAUDE.md?**
No. The rules are injected at session start from the hook and stop when you run `/conserve off`.

**Related skills?**
[claude-code-model-routing](https://github.com/ai-suntzu/claude-code-model-routing) holds the tier table that the delegation rule refers to.

## Topics

`claude-code`, `claude-skills`, `token-optimization`, `claude-sonnet`, `claude-code-hooks`, `session-start-hook`, `agent-skills`, `sun-tzu`

## More from AI Suntzu

- [claude-code-model-routing](https://github.com/ai-suntzu/claude-code-model-routing): route each subtask to the cheapest model that clears it.
- [fable-mode-for-opus](https://github.com/ai-suntzu/fable-mode-for-opus): make Opus, Sonnet or Haiku verify before answering.
- [debug-ai](https://github.com/ai-suntzu/debug-ai): find out why a Claude output missed your intent.

## License

MIT. See [LICENSE](LICENSE).
