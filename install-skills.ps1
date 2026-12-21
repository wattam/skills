$ErrorActionPreference = 'Stop'

$piDir = $env:PI_CODING_AGENT_DIR
if (-not $piDir)
{
    $piDir = Join-Path $HOME '.pi\agent'
}
$claudeDir = $env:CLAUDE_CONFIG_DIR
if (-not $claudeDir)
{
    $claudeDir = Join-Path $HOME '.claude'
}
$piDestination = Join-Path $piDir 'skills'
$claudeDestination = Join-Path $claudeDir 'skills'
$destinations = $piDestination, $claudeDestination
New-Item -ItemType Directory -Path $destinations -Force | Out-Null

$skillRoots = 'development-pipeline', 'agent-pipeline', 'utility' | ForEach-Object { Join-Path $PSScriptRoot $_ }
Get-ChildItem -LiteralPath $skillRoots -Filter SKILL.md -File -Recurse | ForEach-Object {
    foreach ($destination in $destinations)
    {
        Copy-Item -LiteralPath $_.DirectoryName -Destination $destination -Recurse -Force
    }
}
