#!/usr/bin/env pwsh
<#
.SYNOPSIS
  Install or update the opencode-skills in an OpenCode config directory.

.DESCRIPTION
  Copies every skill folder and command file from this repository into the
  destination. Missing files are installed; existing files are left alone
  unless -Update is given (then differing files are replaced, identical ones
  are skipped).

.EXAMPLE
  ./tools/install.ps1
  ./tools/install.ps1 -Update
  ./tools/install.ps1 -Destination D:\tmp\cfg -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$Destination = (Join-Path $HOME ".config/opencode"),
    [switch]$Update
)

$repo = Split-Path -Parent $PSScriptRoot
$installed = 0
$replaced = 0
$skipped = 0

function Install-Item([string]$Source, [string]$Target) {
    if (Test-Path $Target -PathType Leaf) {
        $same = (Get-FileHash $Source).Hash -eq (Get-FileHash $Target).Hash
        if ($same) {
            Write-Host "ok    $Target"
            $script:skipped++
            return
        }
        if (-not $Update) {
            Write-Host "skip  $Target (differs - use -Update to replace)"
            $script:skipped++
            return
        }
        if ($PSCmdlet.ShouldProcess($Target, "replace")) {
            Copy-Item $Source $Target -Force
            Write-Host "update $Target"
            $script:replaced++
        }
        return
    }
    if ($PSCmdlet.ShouldProcess($Target, "install")) {
        $parent = Split-Path -Parent $Target
        if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
        Copy-Item $Source $Target
        Write-Host "add   $Target"
        $script:installed++
    }
}

foreach ($skill in Get-ChildItem $repo -Directory | Where-Object { Test-Path (Join-Path $_.FullName "SKILL.md") }) {
    foreach ($file in Get-ChildItem $skill.FullName -Recurse -File) {
        $rel = $file.FullName.Substring($skill.FullName.Length).TrimStart('\', '/')
        Install-Item $file.FullName (Join-Path $Destination "skills\$($skill.Name)\$rel")
    }
}
foreach ($cmd in Get-ChildItem (Join-Path $repo "commands") -Filter "*.md" -File) {
    Install-Item $cmd.FullName (Join-Path $Destination "commands\$($cmd.Name)")
}

Write-Host "`ninstalled $installed, updated $replaced, skipped $skipped -> $Destination"
Write-Host "OpenCode reloads skills automatically; use /reload to force it."
