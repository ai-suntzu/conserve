#!/usr/bin/env bash
# SessionStart hook — inject conservation-mode rules while ~/.claude/conserve.flag exists. Toggle: /conserve on|off.
# Sonnet only: any other known model gets a one-line nudge instead of the rules. Model unknown (field missing) = rules on.
[ -f "$HOME/.claude/conserve.flag" ] || exit 0
input=$(cat)
model=""; [[ $input =~ \"model\"[[:space:]]*:[[:space:]]*\"([^\"]*)\" ]] && model="${BASH_REMATCH[1]}"
if [ -n "$model" ] && [[ ${model,,} != *sonnet* ]]; then
  echo "Conservation mode is flagged on but this session runs on $model; it only runs on Sonnet. Tell the user once: run /model sonnet to conserve. Do not apply conservation rules on this model."
  exit 0
fi
cat <<'TXT'
## CONSERVATION MODE ON (the user's token budget is very tight; /conserve off to end)
- You think and decide; delegate execution to Sonnet subagents and mechanical work (search, rename, run tests) to Haiku,. Never delegate trivial things you can do in one call.
- Shortest possible answers. No recaps, no tool-output echoes, no optional extras.
- Grep or read line ranges, never whole files. Never re-read a file already seen this session.
- Ask first before costly work: multi-agent runs, /council, deep research, workflows. Optional audits too, but any post-fix audit rule and other explicit gates still apply.
- Compact and model/effort changes are the user to run: when context grows large, say once "run /compact", and remind him once that low effort saves most.
TXT
