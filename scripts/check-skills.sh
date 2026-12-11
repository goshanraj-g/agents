#!/usr/bin/env bash
# Checks that every skill follows the repo rules in AGENTS.md:
#   - SKILL.md has frontmatter with `name` and `description`
#   - `name` matches the folder name, and names are unique across buckets
#   - the skill is listed in README.md and in .claude-plugin/plugin.json
#   - the skill appears as /<name> in skills/workflow/skills-router/ROUTING.md
#   - no em dashes in skill text
# Exits 1 and prints every problem if any rule fails.
set -uo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
cd "$repo"
fail=0
problem() { echo "FAIL: $*"; fail=1; }

seen=""
while IFS= read -r skill_md; do
  dir="$(dirname "$skill_md")"
  folder="$(basename "$dir")"
  rel="./$dir"

  # Frontmatter is the block between the first two `---` lines.
  front="$(awk 'NR==1 && $0!="---"{exit} NR>1 && $0=="---"{exit} NR>1{print}' "$skill_md")"
  name="$(printf '%s\n' "$front" | sed -n 's/^name: *"\{0,1\}\([^"]*\)"\{0,1\} *$/\1/p')"
  desc="$(printf '%s\n' "$front" | grep -c '^description: *[^ ]')"

  [ -n "$front" ] || problem "$skill_md has no frontmatter"
  [ "$name" = "$folder" ] || problem "$skill_md: name '$name' does not match folder '$folder'"
  [ "$desc" -ge 1 ] || problem "$skill_md: missing description"

  case " $seen " in *" $folder "*) problem "duplicate skill name '$folder'";; esac
  seen="$seen $folder"

  grep -q "]($dir/SKILL.md)" README.md || problem "README.md does not link $dir/SKILL.md"
  grep -q "\"$rel\"" .claude-plugin/plugin.json || problem ".claude-plugin/plugin.json does not list $rel"

  # The pattern starts with a space: Git Bash turns an argument that starts
  # with "/" into a Windows path. [^a-z-] stops /pr matching /prototype.
  grep -qE " /$folder([^a-z-]|$)" skills/workflow/skills-router/ROUTING.md || problem "ROUTING.md has no /$folder entry"

  if grep -n "—" "$dir"/*.md >/dev/null 2>&1; then
    problem "$dir has em dashes: $(grep -ln '—' "$dir"/*.md | tr '\n' ' ')"
  fi
done < <(find skills -name SKILL.md | sort)

# Every path in plugin.json must exist.
while IFS= read -r path; do
  [ -f "$path/SKILL.md" ] || problem "plugin.json lists $path, which has no SKILL.md"
done < <(sed -n 's/^ *"\(\.\/skills\/[^"]*\)",\{0,1\} *$/\1/p' .claude-plugin/plugin.json)

if [ "$fail" -eq 0 ]; then
  echo "OK: $(find skills -name SKILL.md | wc -l | tr -d ' ') skills checked"
fi
exit "$fail"
