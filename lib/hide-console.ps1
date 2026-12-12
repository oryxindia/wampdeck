# Hide the console for GUI scripts. This file is only dot-sourced by GUI
# launchers (panel, Pro windows, first-run picker) - CLI scripts never include
# it. Hide immediately, before any WMI or startup work, so no black PowerShell
# window flashes and no blue PowerShell button appears in the taskbar.
#
# For debugging, run with WAMPDECK_KEEP_CONSOLE=1 to keep the console visible.

if (-not $env:WAMPDECK_KEEP_CONSOLE) {
    if (-not ('WdConsoleHider' -as [type])) {
        Add-Type @'
using System;
using System.Runtime.InteropServices;
public class WdConsoleHider {
  [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
}
'@
    }
    try {
        $handle = [WdConsoleHider]::GetConsoleWindow()
        if ($handle -ne [IntPtr]::Zero) { [WdConsoleHider]::ShowWindow($handle, 0) | Out-Null }
    } catch { }
}
