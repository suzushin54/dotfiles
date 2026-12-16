#!/bin/bash
# Claude Code status line: model name, git branch, context usage

input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name')

cwd=$(echo "$input" | jq -r '.workspace.current_dir')
branch=""
if [ -n "$cwd" ] && git -C "$cwd" --no-optional-locks rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  branch=$(git -C "$cwd" --no-optional-locks rev-parse --abbrev-ref HEAD 2>/dev/null)
fi

used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

RESET="\033[0m"
SEP="\033[90m"
CYAN="\033[96m"
GREEN="\033[92m"
YELLOW="\033[93m"

printf "${CYAN}%s${RESET}" "$model"

if [ -n "$branch" ]; then
  printf " ${SEP}|${RESET} ${GREEN}%s${RESET}" "$branch"
fi

if [ -n "$used" ]; then
  printf " ${SEP}|${RESET} ${YELLOW}Context: %.0f%%${RESET}" "$used"
fi

printf "\n"
