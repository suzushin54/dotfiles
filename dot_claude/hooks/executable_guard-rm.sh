#!/bin/bash
# PreToolUse(Bash): 再帰的な rm を検知したら、Claude Code に「ユーザーに確認して」と返す
cmd=$(jq -r '.tool_input.command // empty' | sed -E 's/git[[:space:]]+rm/git-rm/g')  # git rm は git で戻せるので対象外
re='(^|[^[:alnum:]_./-])rm[[:space:]]+([^;&|]*[[:space:]])?(-[[:alnum:]]*[rR][[:alnum:]]*|--recursive)([[:space:]]|$)'
if printf '%s' "$cmd" | grep -Eq "$re"; then
  jq -n --arg c "$cmd" '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"ask",permissionDecisionReason:("再帰的な rm を検知: " + $c)}}'
fi
exit 0
