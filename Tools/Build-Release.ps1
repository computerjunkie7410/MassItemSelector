param(
    [string]$EnginePath = $env:SATISFACTORY_ENGINE_PATH,
    [string]$SharedToolsPath = $env:SATISFACTORY_SHARED_TOOLS
)
$ErrorActionPreference = 'Stop'
if (!$SharedToolsPath) {
    $SharedToolsPath = Join-Path $PSScriptRoot '..\..\..\..\.mod-development\Tools'
}
$builder = Join-Path $SharedToolsPath 'Build-CleanRelease.ps1'
if (!(Test-Path -LiteralPath $builder -PathType Leaf)) { throw 'Shared release tools are missing; provide -SharedToolsPath' }
& $builder -ModPath (Join-Path $PSScriptRoot '..') -PackageVerifier (Join-Path $PSScriptRoot 'VerifyRelease.py') -EnginePath $EnginePath -PakRulesPath (Join-Path $PSScriptRoot 'PackageRules.ini')
