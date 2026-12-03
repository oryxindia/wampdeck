# Hide the console window only when this script was launched from a desktop
# shortcut, Explorer, or a .cmd file. When launched from another terminal or a
# build tool, the console is left alone so the caller is never affected.

$parentId = (Get-CimInstance Win32_Process -Filter "ProcessId = $PID" -ErrorAction SilentlyContinue).ParentProcessId
$parentName = ''
if ($parentId) { $parentName = (Get-Process -Id $parentId -ErrorAction SilentlyContinue).ProcessName }
if ($parentName -in @('explorer', 'cmd', 'wscript', 'cscript', 'WampDeck', 'conhost')) {
    Add-Type @'
using System;
using System.Runtime.InteropServices;
public class WdConsoleHider {
  [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
}
'@
    $handle = [WdConsoleHider]::GetConsoleWindow()
    if ($handle -ne [IntPtr]::Zero) { [WdConsoleHider]::ShowWindow($handle, 0) | Out-Null }
}
