# Links this skills repo into Claude Code and Codex. Safe to re-run.
# Usage: pwsh ./install.ps1 [-HomeDir <path>]
param([string]$HomeDir = $HOME)

$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot
$agentsSkills = Join-Path $HomeDir '.agents/skills'
$claudeSkills = Join-Path $HomeDir '.claude/skills'
$codexAgents = Join-Path $HomeDir '.codex/AGENTS.md'
$claudeMd = Join-Path $HomeDir '.claude/CLAUDE.md'
$globalAgents = Join-Path $repo 'global/AGENTS.md'

function Test-SameTarget($link, $target) {
    $item = Get-Item $link -Force
    if (-not $item.LinkType) { return $false }
    return (Resolve-Path $item.Target).Path -eq (Resolve-Path $target).Path
}

function New-Link($link, $target) {
    if (Test-Path $link) {
        if (Test-SameTarget $link $target) { return }
        Write-Warning "Skipped $link (already exists and is not a link to $target)"
        return
    }
    New-Item -ItemType Directory -Force (Split-Path $link) | Out-Null
    try {
        New-Item -ItemType SymbolicLink -Path $link -Target $target | Out-Null
        Write-Host "Linked $link -> $target"
    } catch {
        throw "Could not create a symlink at $link. On Windows, turn on Developer Mode or run as administrator. $_"
    }
}

# Codex reads ~/.agents/skills. Link it when the repo was cloned elsewhere.
if ((Resolve-Path $repo).Path -ne $(if (Test-Path $agentsSkills) { (Resolve-Path $agentsSkills).Path } else { '' })) {
    New-Link $agentsSkills $repo
}

# Claude Code reads ~/.claude/skills.
Get-ChildItem $repo -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') } | ForEach-Object {
    New-Link (Join-Path $claudeSkills $_.Name) $_.FullName
}

# Global instructions: Codex reads AGENTS.md, Claude imports it.
if ((Test-Path $codexAgents) -and -not (Get-Item $codexAgents -Force).LinkType -and
    ((Get-FileHash $codexAgents).Hash -eq (Get-FileHash $globalAgents).Hash)) {
    Remove-Item $codexAgents -Confirm:$false
}
New-Link $codexAgents $globalAgents

$import = '@' + ($codexAgents -replace '\\', '/')
if (-not (Test-Path $claudeMd)) {
    New-Item -ItemType Directory -Force (Split-Path $claudeMd) | Out-Null
    Set-Content -Path $claudeMd -Value $import -NoNewline:$false
    Write-Host "Created $claudeMd"
} elseif (-not (Select-String -Path $claudeMd -SimpleMatch $import -Quiet)) {
    Write-Warning "$claudeMd exists without the import. Add this line yourself: $import"
}

Write-Host 'Done.'
