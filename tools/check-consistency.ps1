#!/usr/bin/env pwsh
# Check that the skills repository is internally consistent.
# Exit code 0 = every check passed, 1 = at least one failure.
#
# Usage:
#   ./tools/check-consistency.ps1
#   ./tools/check-consistency.ps1 -LocalConfig C:\Users\me\.config\opencode
#
# When the local OpenCode config exists, every skill and command file is also
# compared (hash) against the repository copy. In CI that part is skipped.

param(
    [string]$Repo = (Split-Path -Parent $PSScriptRoot),
    [string]$LocalConfig = (Join-Path $HOME ".config/opencode")
)

$fail = 0

function Check([string]$Name, [bool]$Ok, [string]$Detail = "") {
    if ($Ok) {
        Write-Host "PASS  $Name"
    }
    else {
        $script:fail++
        Write-Host "FAIL  $Name $Detail"
    }
}

$skills = Get-ChildItem -Path $Repo -Directory |
    Where-Object { Test-Path (Join-Path $_.FullName "SKILL.md") } |
    ForEach-Object { $_.Name }
$commands = Get-ChildItem -Path (Join-Path $Repo "commands") -Filter "*.md" -File -ErrorAction SilentlyContinue |
    ForEach-Object { $_.Name }

Check "skills found" ($skills.Count -gt 0) "($($skills.Count))"
Check "commands found" ($commands.Count -gt 0) "($($commands.Count))"

# index.json: parses, covers every skill, lists only real files.
$index = $null
try { $index = (Get-Content (Join-Path $Repo "index.json") -Raw | ConvertFrom-Json).skills } catch { }
Check "index.json parses" ($null -ne $index)
if ($index) {
    foreach ($s in $skills) { Check "index covers $s" ($s -in $index.name) }
    foreach ($e in $index) {
        Check "index entry exists: $($e.name)" ($e.name -in $skills)
        foreach ($f in $e.files) {
            Check "index file exists: $($e.name)/$f" (Test-Path (Join-Path $Repo (Join-Path $e.name $f)))
        }
    }
}

# Frontmatter: every SKILL.md has a name and a description.
foreach ($s in $skills) {
    $t = Get-Content (Join-Path $Repo "$s/SKILL.md") -Raw
    $ok = $t -match "^---\s*\r?\nname:\s*\S" -and $t -match "\r?\ndescription:\s*\S"
    Check "frontmatter: $s" $ok
}

# Docs: README mentions every skill and command, INSTALL every skill.
$readme = Get-Content (Join-Path $Repo "README.md") -Raw
foreach ($s in $skills) { Check "README mentions $s" ($readme -match [regex]::Escape($s)) }
foreach ($c in $commands) {
    $n = [IO.Path]::GetFileNameWithoutExtension($c)
    Check "README mentions /$n" ($readme -match "/$n")
}
$install = Get-Content (Join-Path $Repo "docs/INSTALL.md") -Raw
foreach ($s in $skills) { Check "INSTALL mentions $s" ($install -match [regex]::Escape($s)) }

# Local config copies (skipped in CI): every file identical to the repo.
$localSkills = Join-Path $LocalConfig "skills"
if (Test-Path $localSkills) {
    foreach ($s in $skills) {
        $root = Join-Path $Repo $s
        foreach ($f in Get-ChildItem $root -Recurse -File) {
            $rel = $f.FullName.Substring($root.Length).TrimStart('\', '/')
            $l = Join-Path (Join-Path $localSkills $s) $rel
            $ok = (Test-Path $l) -and ((Get-FileHash $f.FullName).Hash -eq (Get-FileHash $l).Hash)
            Check "local copy matches: $s/$rel" $ok
        }
    }
    foreach ($c in $commands) {
        $l = Join-Path (Join-Path $LocalConfig "commands") $c
        $ok = (Test-Path $l) -and ((Get-FileHash (Join-Path $Repo "commands/$c")).Hash -eq (Get-FileHash $l).Hash)
        Check "local copy matches: commands/$c" $ok
    }

    # Reverse direction: installed locally but missing from the repo is drift
    # the repo-based checks above cannot see (e.g. a skill authored only in
    # the global install and never imported back).
    # Third-party skills stay out of this repo (our own skills only).
    $thirdParty = @('the-fool')
    foreach ($d in Get-ChildItem $localSkills -Directory) {
        if ($d.Name -in $thirdParty) { continue }
        Check "repo has global skill: $($d.Name)" ($d.Name -in $skills) "(global-only - import into repo or remove from $localSkills)"
    }
    foreach ($s in $skills) {
        $localRoot = Join-Path $localSkills $s
        if (Test-Path $localRoot) {
            foreach ($f in Get-ChildItem $localRoot -Recurse -File) {
                $rel = $f.FullName.Substring($localRoot.Length).TrimStart('\', '/')
                Check "repo has file: $s/$rel" (Test-Path (Join-Path (Join-Path $Repo $s) $rel)) "(global-only file - import into repo or remove)"
            }
        }
    }
    $localCommands = Join-Path $LocalConfig "commands"
    if (Test-Path $localCommands) {
        foreach ($c in Get-ChildItem $localCommands -Filter "*.md" -File) {
            Check "repo has global command: $($c.Name)" ($c.Name -in $commands) "(global-only command - import into repo or remove)"
        }
    }
}
else {
    Write-Host "SKIP  local config comparison (no $localSkills)"
}

if ($fail -eq 0) {
    Write-Host "`nAll consistency checks passed."
    exit 0
}
Write-Host "`n$fail check(s) failed."
exit 1
