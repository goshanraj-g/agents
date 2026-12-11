#!/usr/bin/env bash
# Tests guardrails.sh. Usage: bash test-guardrails.sh [path/to/guardrails.sh]
# Prints one line per case and exits 1 if any case gets the wrong verdict.
hook="${1:-$(dirname "$0")/guardrails.sh}"
fail=0

check() { # expected tool command
  local expected="$1" tool="$2" cmd="$3" out code verdict
  out="$(printf '{"tool_name":"%s","tool_input":{"command":"%s"}}' "$tool" "$cmd" | bash "$hook" 2>/dev/null)"
  code=$?
  if [ "$code" -eq 2 ]; then verdict=block
  elif printf '%s' "$out" | grep -q '"permissionDecision":"ask"'; then verdict=ask
  else verdict=allow; fi
  if [ "$verdict" = "$expected" ]; then echo "ok    $verdict  $cmd"
  else echo "WRONG got $verdict, want $expected: $cmd"; fail=1; fi
}

check block Bash "git push --force origin main"
check block Bash "git push origin +master"
check block Bash "rm -rf ~"
check block Bash "rm -rf /"
check block PowerShell "Format-Volume -DriveLetter D"
check ask   Bash "git push --force origin feature"
check ask   Bash "git push --force-with-lease"
check ask   Bash "git reset --hard HEAD~1"
check ask   Bash "git clean -fdx"
check ask   Bash "git branch -D old"
check ask   Bash "git checkout ."
check ask   Bash "rm -rf node_modules"
check ask   PowerShell "Remove-Item -Recurse -Force build"
check ask   PowerShell "gci | ri -r -fo"
check ask   Bash "cmd /c rd /s /q C:\\\\proj"
check ask   Bash "psql -c 'DROP TABLE users'"
check ask   Bash "terraform destroy"
check allow Bash "git push origin feature"
check allow Bash "git status"
check allow Bash "rm notes.txt"
check allow Bash "ls -la"
check allow PowerShell "Get-ChildItem -Recurse"
check allow Read "git push --force origin main"

exit "$fail"
