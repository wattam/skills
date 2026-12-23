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
New-Item -ItemType Directory -Path $piDestination, $claudeDestination -Force | Out-Null

function Install-Skills([string]$Destination, [string[]]$Categories)
{
    $skillRoots = $Categories | ForEach-Object { Join-Path $PSScriptRoot $_ }
    Get-ChildItem -LiteralPath $skillRoots -Filter SKILL.md -File -Recurse | ForEach-Object {
        Copy-Item -LiteralPath $_.DirectoryName -Destination $Destination -Recurse -Force
    }
}

Install-Skills $piDestination 'development-pipeline', 'agent-pipeline', 'utility'
Install-Skills $claudeDestination 'development-pipeline', 'utility'

$bloodCommand = Get-Command blood.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
$bloodRoot = if ($bloodCommand)
{
    Split-Path (Split-Path $bloodCommand.Source)
}
else
{
    Join-Path $env:LOCALAPPDATA 'Programs\Blood'
}
$bloodSkill = Join-Path $bloodRoot 'share\blood\skill'
if (Test-Path -LiteralPath (Join-Path $bloodSkill 'SKILL.md') -PathType Leaf)
{
    foreach ($destination in $piDestination, $claudeDestination)
    {
        $bloodDestination = Join-Path $destination 'blood'
        if (Test-Path -LiteralPath $bloodDestination)
        {
            Remove-Item -LiteralPath $bloodDestination -Recurse -Force
        }
        Copy-Item -LiteralPath $bloodSkill -Destination $bloodDestination -Recurse
    }
}
