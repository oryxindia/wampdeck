# One-command release build: compile -> optional sign -> SHA-256 manifest.
# Signing is opt-in through WAMPDECK_SIGN_* environment variables. Without them
# the build is unsigned and still succeeds.

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$iscc = Join-Path $env:LOCALAPPDATA 'Programs\Inno Setup 6\ISCC.exe'
if (-not (Test-Path $iscc)) { $iscc = 'C:\Program Files (x86)\Inno Setup 6\ISCC.exe' }
if (-not (Test-Path $iscc)) { throw 'ISCC.exe not found. Install Inno Setup 6.' }

Push-Location $root
try { & $iscc 'installer\WampDeck.iss' }
finally { Pop-Location }
if ($LASTEXITCODE -ne 0) { throw "ISCC failed with exit code $LASTEXITCODE" }

$setup = Join-Path $root 'dist\WampDeck-Setup.exe'
& (Join-Path $PSScriptRoot 'sign-build.ps1') -File $setup
& (Join-Path $PSScriptRoot 'write-checksums.ps1') -Files $setup -Out (Join-Path $root 'dist\SHA256SUMS.txt')
Write-Host ('Release build ready: ' + $setup) -ForegroundColor Green
