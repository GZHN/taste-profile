# Forwards to the monorepo release script. Run this from spicetify-custom-apps.
$ErrorActionPreference = 'Stop'
$PackageRoot = Split-Path -Parent $PSScriptRoot
$Shared = [System.IO.Path]::GetFullPath((Join-Path $PackageRoot '..\..\scripts\sync-release.ps1'))
if (-not (Test-Path -LiteralPath $Shared)) {
    throw "Release from the spicetify-custom-apps monorepo. Shared script not found: $Shared"
}
& $Shared -Package $PackageRoot @args
