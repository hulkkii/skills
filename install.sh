#!/usr/bin/env sh
# Links this skills repo into Claude Code and Codex. Safe to re-run.
# Usage: ./install.sh   (set HOME to install somewhere else)
# On Windows, use install.ps1: Git Bash copies instead of linking.
set -eu

repo=$(cd "$(dirname "$0")" && pwd -P)
agents_skills="$HOME/.agents/skills"
claude_skills="$HOME/.claude/skills"
codex_agents="$HOME/.codex/AGENTS.md"
claude_md="$HOME/.claude/CLAUDE.md"
global_agents="$repo/global/AGENTS.md"

link() { # link <path> <target>
  if [ -L "$1" ] && [ "$(cd "$(dirname "$1")" && readlink "$1")" = "$2" ]; then return; fi
  if [ -e "$1" ] || [ -L "$1" ]; then
    echo "warning: skipped $1 (already exists and is not a link to $2)" >&2
    return
  fi
  mkdir -p "$(dirname "$1")"
  ln -s "$2" "$1"
  echo "Linked $1 -> $2"
}

# Codex reads ~/.agents/skills. Link it when the repo was cloned elsewhere.
if [ "$(cd "$agents_skills" 2>/dev/null && pwd -P)" != "$repo" ]; then
  link "$agents_skills" "$repo"
fi

# Claude Code reads ~/.claude/skills.
for dir in "$repo"/*/; do
  [ -f "$dir/SKILL.md" ] || continue
  name=$(basename "$dir")
  link "$claude_skills/$name" "$repo/$name"
done

# Global instructions: Codex reads AGENTS.md, Claude imports it.
if [ -f "$codex_agents" ] && [ ! -L "$codex_agents" ] && cmp -s "$codex_agents" "$global_agents"; then
  rm "$codex_agents"
fi
link "$codex_agents" "$global_agents"

import="@$codex_agents"
if [ ! -e "$claude_md" ]; then
  mkdir -p "$(dirname "$claude_md")"
  echo "$import" > "$claude_md"
  echo "Created $claude_md"
elif ! grep -qxF "$import" "$claude_md"; then
  echo "warning: $claude_md exists without the import. Add this line yourself: $import" >&2
fi

echo "Done."
