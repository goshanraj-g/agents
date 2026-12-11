#!/usr/bin/env bash
# Links every skill in this repo into ~/.claude/skills (Claude Code) and
# ~/.agents/skills (Codex and other Agent Skills harnesses), for macOS and Linux.
# On Windows, use scripts/link-skills.ps1 instead.
#
# Each entry is a symlink into this repo, so `git pull` updates the installed
# skills. An existing real folder with the same name is skipped, never deleted.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"

for dest in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
  mkdir -p "$dest"
  find "$repo/skills" -name SKILL.md -print0 | while IFS= read -r -d '' skill_md; do
    src="$(dirname "$skill_md")"
    name="$(basename "$src")"
    target="$dest/$name"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
      echo "skipped $name: $target is a real folder. Move it away and rerun." >&2
      continue
    fi
    ln -sfn "$src" "$target"
    echo "linked $name -> $src"
  done
done
