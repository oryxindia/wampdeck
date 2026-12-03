# Writes a SHA-256 checksum manifest for release files.
#   powershell -File scripts\write-checksums.ps1 -Files dist\WampDeck-Setup.exe -Out dist\SHA256SUMS.txt
#   ... -Append   (add to an existing manifest instead of replacing it)

param(
    [Parameter(Mandatory = $true)][string[]]$Files,
    [string]$Out = '',
    [switch]$Append
)

$ErrorActionPreference = 'Stop'
$lines = @()
foreach ($file in $Files) {
    if (-not (Test-Path -LiteralPath $file)) { throw "File not found: $file" }
    $item = Get-Item -LiteralPath $file
    $hash = (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash.ToLowerInvariant()
    $lines += ($item.Name + '  ' + $hash)
    $lines += ($item.Name + ' bytes  ' + $item.Length)
}
if (-not $Out) { $Out = Join-Path (Split-Path -Parent (Resolve-Path -LiteralPath $Files[0]).Path) 'SHA256SUMS.txt' }
if ($Append -and (Test-Path -LiteralPath $Out)) { $lines = @(Get-Content -LiteralPath $Out) + $lines }
$fullOut = [IO.Path]::GetFullPath($Out)
[IO.File]::WriteAllLines($fullOut, $lines, (New-Object System.Text.UTF8Encoding($false)))
Write-Host ('Checksums written: ' + $Out)
