# Optional Authenticode signing for an already-built WampDeck executable.
# Reads secrets from environment variables only. Nothing is stored in the repo
# and no password is ever printed. With no signing variables set this exits 0.
#
#   $env:WAMPDECK_SIGN_THUMBPRINT = '<cert SHA1 in CurrentUser\My>'   (store cert)
#   $env:WAMPDECK_SIGN_PFX       = 'C:\secure\wampdeck.pfx'          (or a PFX)
#   $env:WAMPDECK_SIGN_PFX_PASS  = '<pfx password>'
#   $env:WAMPDECK_SIGN_TOOL      = 'C:\...\signtool.exe'             (optional)
#   $env:WAMPDECK_SIGN_TIMESTAMP = 'http://timestamp.digicert.com'   (optional)

param([Parameter(Mandatory = $true)][string]$File)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $File)) { throw "File not found: $File" }

$thumb = $env:WAMPDECK_SIGN_THUMBPRINT
$pfx = $env:WAMPDECK_SIGN_PFX
$password = $env:WAMPDECK_SIGN_PFX_PASS
$timestamp = if ($env:WAMPDECK_SIGN_TIMESTAMP) { $env:WAMPDECK_SIGN_TIMESTAMP } else { 'http://timestamp.digicert.com' }

if (-not $thumb -and -not $pfx) {
    Write-Host 'Signing skipped: no WAMPDECK_SIGN_THUMBPRINT or WAMPDECK_SIGN_PFX set.'
    return
}

$signtool = $env:WAMPDECK_SIGN_TOOL
if (-not $signtool -or -not (Test-Path -LiteralPath $signtool)) {
    $roots = @('C:\Program Files (x86)\Windows Kits\10\bin', (Join-Path $env:LOCALAPPDATA 'wampdeck-build-tools'))
    foreach ($root in $roots) {
        if (-not (Test-Path $root)) { continue }
        $found = Get-ChildItem $root -Recurse -Filter signtool.exe -ErrorAction SilentlyContinue |
            Where-Object { $_.FullName -match '\\x64\\signtool\.exe$' } |
            Sort-Object FullName -Descending | Select-Object -First 1
        if ($found) { $signtool = $found.FullName; break }
    }
}
if (-not $signtool -or -not (Test-Path -LiteralPath $signtool)) {
    throw 'signtool.exe not found. Set WAMPDECK_SIGN_TOOL or install the Windows SDK signing tools.'
}

$args = @('sign', '/fd', 'SHA256', '/td', 'SHA256', '/tr', $timestamp)
if ($thumb) {
    $args += @('/sha1', ($thumb -replace '\s', ''))
} else {
    if (-not (Test-Path -LiteralPath $pfx)) { throw "PFX not found: $pfx" }
    $args += @('/f', (Resolve-Path -LiteralPath $pfx).Path)
    if ($password) { $args += @('/p', $password) }
}
$args += (Resolve-Path -LiteralPath $File).Path

Write-Host ('Signing: ' + (Split-Path -Leaf $File))
& $signtool @args 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw "signtool failed with exit code $LASTEXITCODE" }

$sig = Get-AuthenticodeSignature -LiteralPath $File
if ($sig.Status -ne 'Valid') { throw ('Signature verification failed: ' + $sig.StatusMessage) }
Write-Host ('Signed OK: ' + $sig.SignerCertificate.Subject) -ForegroundColor Green
