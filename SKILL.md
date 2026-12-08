---
name: conserve
description: Toggle token-conservation mode (Sonnet only). Typed command only: /conserve on, /conserve off, /conserve status. The flag is read by hooks/conserve-mode.sh at session start.
disable-model-invocation: true
---

# Conserve

Argument `on` (or none): run `touch ~/.claude/conserve.flag`. If this session is on Sonnet, follow the rules in `hooks/conserve-mode.sh` for the rest of it and say "Conservation mode on" in one line. If it is on any other model, say "Flag set, but conserve only runs on Sonnet: run /model sonnet" and do not apply the rules.
Argument `off`: run `rm -f ~/.claude/conserve.flag`, say "off" in one line.
Argument `status`: report whether the flag file exists.

## Setup

Copy `hooks/conserve-mode.sh` to `~/.claude/hooks/` and add it as a SessionStart hook in `~/.claude/settings.json`. Without the hook the flag does nothing.
