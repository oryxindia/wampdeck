# Lightweight UI-thread watchdog for WampDeck.
# Logs stalls (>1000 ms) with the exact handler name and periodic GDI/USER
# handle counts so future freezes are diagnosable from logs\ui-watchdog.log.

Add-Type @'
using System;
using System.Runtime.InteropServices;
public static class WdUiResources {
    [DllImport("user32.dll")]
    public static extern uint GetGuiResources(IntPtr hProcess, uint uiFlags);
}
'@ -ErrorAction SilentlyContinue

$script:UiWatchdogLog = $null
$script:UiWatchdogLastCounts = [datetime]::MinValue

function Initialize-UiWatchdog {
    $script:UiWatchdogLog = Join-Path $LogDir 'ui-watchdog.log'
    try {
        $dir = Split-Path -Parent $script:UiWatchdogLog
        if ($dir -and -not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
        if (-not (Test-Path $script:UiWatchdogLog)) {
            ('{0} watchdog started (pid {1})' -f (Get-Date -Format 'o'), $PID) |
                Out-File -FilePath $script:UiWatchdogLog -Append -Encoding UTF8
        }
    } catch { }
}

function Get-UiResourceLine {
    try {
        $p = [System.Diagnostics.Process]::GetCurrentProcess()
        $gdi = [WdUiResources]::GetGuiResources($p.Handle, 0)
        $usr = [WdUiResources]::GetGuiResources($p.Handle, 1)
        return ('gdi={0} user={1}' -f $gdi, $usr)
    } catch { return 'gdi=? user=?' }
}

function Write-UiWatchdog {
    param(
        [Parameter(Mandatory = $true)][string]$Handler,
        [Parameter(Mandatory = $true)][int]$ElapsedMs,
        [string]$Detail = ''
    )
    if (-not $script:UiWatchdogLog) { Initialize-UiWatchdog }
    try {
        $now = Get-Date
        $line = ''
        if ($ElapsedMs -gt 1000) {
            $line = ('{0} STALL {1} {2} ms {3} [{4}]' -f $now.ToString('o'), $Handler, $ElapsedMs, $Detail, (Get-UiResourceLine))
        } elseif (($now - $script:UiWatchdogLastCounts).TotalSeconds -gt 30) {
            $script:UiWatchdogLastCounts = $now
            $line = ('{0} OK {1} {2} ms [{3}]' -f $now.ToString('o'), $Handler, $ElapsedMs, (Get-UiResourceLine))
        }
        if ($line) { $line | Out-File -FilePath $script:UiWatchdogLog -Append -Encoding UTF8 }
    } catch { }
}
