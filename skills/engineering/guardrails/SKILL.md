---
name: guardrails
description: Use when the user wants Claude Code stopped from running destructive commands (force push, reset --hard, rm -rf, dropping tables), or asks to set up safety hooks.
---

# Guardrails

Install a Claude Code hook that checks every shell command before it runs. It has two tiers:

- **Block:** never allowed. Force push to `main` or `master`, `rm -rf` of `/` or home, disk wipes.
- **Ask:** Claude Code asks the user first. Other force pushes, `git reset --hard`, `git clean -f`, `git branch -D`, any recursive delete (bash, PowerShell, or cmd), `DROP TABLE`, `DELETE` with no `WHERE`, `terraform destroy`, `kubectl delete`, and similar.

The hook is [guardrails.sh](./guardrails.sh). It runs in macOS bash and in Git Bash on Windows, needs no `jq`, and checks both the Bash and PowerShell tools.

## 1. Pick the scope

Ask the user: **all projects** (`~/.claude/`) or **this project only** (`.claude/` in the repo)? Recommend all projects.

## 2. Copy the hook

Copy `guardrails.sh` from this skill's folder to `<scope>/hooks/guardrails.sh`. On macOS and Linux, run `chmod +x` on it.

## 3. Register the hook

Read the settings file first: `~/.claude/settings.json` for all projects, or `.claude/settings.json` for one project. Merge this entry into `hooks.PreToolUse`, keeping every existing setting and hook:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash|PowerShell",
        "hooks": [
          { "type": "command", "command": "bash ~/.claude/hooks/guardrails.sh" }
        ]
      }
    ]
  }
}
```

For project scope, use `bash \"$CLAUDE_PROJECT_DIR\"/.claude/hooks/guardrails.sh` as the command. Starting it with `bash` makes it work on Windows, where Claude Code needs Git Bash installed to run hooks.

Show the user the merged file and confirm before writing it.

## 4. Test it

Run the test script against the installed copy:

```bash
bash <this skill's folder>/test-guardrails.sh <scope>/hooks/guardrails.sh
```

Every line must start with `ok`. Then tell the user to restart Claude Code or open `/hooks` so the hook loads.

## 5. Offer to customize

Ask if they want to move anything between tiers, or add patterns for their own tools. Patterns are extended regex, matched without case. Edit the arrays at the top of the installed copy, add a case to the test script, and rerun it.

## Limits

String matching can't see a command built at runtime (`eval "$x"`, `iex`). For a hard stop that no wording gets around, also add permission deny rules, which Claude Code parses itself:

```json
{ "permissions": { "deny": ["Bash(git push --force*)", "PowerShell(Format-Volume*)"] } }
```

Guardrails slow the agent down. They don't replace backups or branch protection on the remote.

Inspired by Matt Pocock's `git-guardrails-claude-code` and gstack's `/careful` (both MIT). See `THIRD_PARTY_NOTICES.md`.
