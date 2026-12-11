# Links every skill in this repo into ~/.claude/skills (Claude Code) and
# ~/.agents/skills (Codex and other Agent Skills harnesses).
#
# Each entry is a directory junction into this repo, so `git pull` updates the
# installed skills. Junctions need no admin rights or Developer Mode.
# An existing real folder with the same name is skipped, never deleted.
#
# Usage: powershell -ExecutionPolicy Bypass -File scripts/link-skills.ps1

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$dests = @(
    (Join-Path $HOME '.claude\skills'),
    (Join-Path $HOME '.agents\skills')
)

$skills = Get-ChildItem -Path (Join-Path $repo 'skills') -Recurse -Filter 'SKILL.md' |
    ForEach-Object { $_.Directory }

foreach ($dest in $dests) {
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    foreach ($skill in $skills) {
        $target = Join-Path $dest $skill.Name
        $existing = Get-Item -LiteralPath $target -Force -ErrorAction SilentlyContinue
        if ($existing) {
            if ($existing.LinkType) {
                # Remove only the link itself, never the folder it points to.
                [System.IO.Directory]::Delete($target)
            } else {
                Write-Warning "skipped $($skill.Name): $target is a real folder. Move it away and rerun."
                continue
            }
        }
        New-Item -ItemType Junction -Path $target -Target $skill.FullName | Out-Null
        Write-Output "linked $($skill.Name) -> $($skill.FullName)"
    }
}
