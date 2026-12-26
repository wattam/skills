$ErrorActionPreference = 'Stop'

$piDir = $env:PI_CODING_AGENT_DIR
if (-not $piDir)
{
    $piDir = Join-Path $HOME '.pi\agent'
}
$destination = Join-Path $piDir 'skills'
New-Item -ItemType Directory -Path $destination -Force | Out-Null

$skillRoots = 'development-pipeline', 'agent-pipeline', 'utility' | ForEach-Object { Join-Path $PSScriptRoot $_ }
Get-ChildItem -LiteralPath $skillRoots -Filter SKILL.md -File -Recurse | ForEach-Object {
    Copy-Item -LiteralPath $_.DirectoryName -Destination $destination -Recurse -Force
}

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
    $bloodDestination = Join-Path $destination 'blood'
    if (Test-Path -LiteralPath $bloodDestination)
    {
        Remove-Item -LiteralPath $bloodDestination -Recurse -Force
    }
    Copy-Item -LiteralPath $bloodSkill -Destination $bloodDestination -Recurse
}
