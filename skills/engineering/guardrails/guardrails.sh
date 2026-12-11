#!/usr/bin/env bash
# Claude Code PreToolUse hook: stops destructive shell commands.
#
#   BLOCK: never allowed (exit 2; Claude sees the reason).
#   ASK:   Claude Code asks the user before running it.
#
# Reads the hook's JSON on stdin and matches against the whole payload, so it
# needs no jq. Works with macOS bash 3.2 and Git Bash on Windows.
# Add your own patterns to the arrays below (extended regex, case-insensitive).

input="$(cat)"

# Only shell tools carry commands worth checking.
case "$input" in
  *'"tool_name":"Bash"'*|*'"tool_name": "Bash"'*|*'"tool_name":"PowerShell"'*|*'"tool_name": "PowerShell"'*) ;;
  *) exit 0 ;;
esac

BLOCK_PATTERNS=(
  'push[^"]*(--force|-f\b)[^"]*\b(main|master)\b'   # force push to main or master
  'push[^"]*\+(main|master)\b'
  'rm +-[a-z]*r[a-z]* +(/|~|\$HOME)( |"|$)'         # rm -rf of root or home
  '\bmkfs\b|\bdd +[^"]*of=/dev/'                      # disk wipes
  '\b(Format-Volume|Clear-Disk)\b'
)

ASK_PATTERNS=(
  'git +push[^"]*(--force|-f\b|--force-with-lease)'
  'git +reset +--hard'
  'git +clean +-[a-z]*f'
  'git +branch +-D\b'
  'git +(checkout|restore) +(\.|--)( |"|$)'
  'git +stash +(drop|clear)'
  'git +(filter-branch|filter-repo)'
  '\brm +-[a-z]*r'                                    # any recursive rm
  '\b(Remove-Item|ri|rm|del|rd|rmdir)\b[^"]*-(r|recurse|fo|force)\b'
  '\b(rd|rmdir|del) +/s\b'
  '\b(DROP +(TABLE|DATABASE)|TRUNCATE +TABLE)\b'
  'DELETE +FROM +[a-z_."]+ *(;|"|$)'                  # DELETE with no WHERE
  '\b(prisma +migrate +reset|dropdb|FLUSHALL)\b'
  '\bterraform +destroy\b'
  '\bkubectl +delete\b'
  '\bdocker +(system +prune|rm +-f)'
)

for p in "${BLOCK_PATTERNS[@]}"; do
  if printf '%s' "$input" | grep -qiE "$p"; then
    echo "BLOCKED by guardrails: this command matches '$p', which is never allowed. Ask the user to run it themselves if they really mean it." >&2
    exit 2
  fi
done

for p in "${ASK_PATTERNS[@]}"; do
  if printf '%s' "$input" | grep -qiE "$p"; then
    reason="guardrails: this command looks destructive (matches '$p')."
    reason="${reason//\\/\\\\}"
    reason="${reason//\"/\\\"}"
    printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"%s"}}\n' "$reason"
    exit 0
  fi
done

exit 0
