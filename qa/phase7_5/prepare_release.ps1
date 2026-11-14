param(
    [string]$Godot = 'C:/Users/prana/Downloads/Godot_v4.7.2-stable_win64.exe/Godot_v4.7.2-stable_win64_console.exe'
)
$ErrorActionPreference = 'Stop'
$phaseProject = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
Set-Location -LiteralPath $phaseProject
# Isolate templates, preferences and saves; never touch reference projects or remotes.
$env:APPDATA = Join-Path $phaseProject 'qa/phase7_5/export-profile'
$env:LOCALAPPDATA = Join-Path $phaseProject 'qa/phase7_5/local'
$phaseTemplates = Join-Path $env:APPDATA 'Godot/export_templates/4.7.2.stable'
New-Item -ItemType Directory -Force -Path $phaseTemplates,'builds/phase7_5-web','builds/phase7_5-windows' | Out-Null
# Install matching official templates into $phaseTemplates before running this script.
# Windows PowerShell promotes native stderr to errors. Preserve it in each log,
# then assess the actual native exit code (including certificate-store warnings).
$ErrorActionPreference = 'Continue'
& $Godot --headless --path . --export-release 'Web' 'builds/phase7_5-web/index.html' *> 'qa/phase7_5/export-web.log'
$phaseWebExit = $LASTEXITCODE
Write-Output "Web export exit=$phaseWebExit"
if ($phaseWebExit -eq 0) { New-Item -ItemType File -Force 'builds/phase7_5-web/.nojekyll' | Out-Null }
& $Godot --headless --path . --export-release 'Windows Desktop' 'builds/phase7_5-windows/TMTD-Enhanced-Edition.exe' *> 'qa/phase7_5/export-windows.log'
$phaseWindowsExit = $LASTEXITCODE
Write-Output "Windows export exit=$phaseWindowsExit"
# This pack is useful for integrity checks, but is not a standalone Windows build.
& $Godot --headless --path . --export-pack 'Windows Desktop' 'builds/phase7_5-windows/TMTD-Enhanced-Edition.pck' *> 'qa/phase7_5/export-windows-pack.log'
Write-Output "Windows resource pack exit=$LASTEXITCODE"
Get-ChildItem -File 'builds/phase7_5-web','builds/phase7_5-windows' | ForEach-Object {
    [PSCustomObject]@{File=$_.FullName;Bytes=$_.Length;SHA256=(Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash}
} | ConvertTo-Json | Set-Content -Encoding UTF8 'qa/phase7_5/release-artifacts.json'
if ($phaseWebExit -ne 0 -or $phaseWindowsExit -ne 0) { exit 1 }
