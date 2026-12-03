# Hide the console for GUI child processes. CLI scripts do not dot-source this
# file, so command-line output stays visible where it is needed.
#
# Hide when started from a desktop shortcut, Explorer, cmd, wscript, the
# WampDeck launcher, OR from the WampDeck panel / another Pro GUI window.
# A build tool or unrelated terminal is never affected.

$parentId = (Get-CimInstance Win32_Process -Filter "ProcessId = $PID" -ErrorAction SilentlyContinue).ParentProcessId
$parentName = ''
$parentCommand = ''
if ($parentId) {
    $parent = Get-CimInstance Win32_Process -Filter "ProcessId = $parentId" -ErrorAction SilentlyContinue
    if ($parent) {
        $parentName = [string]$parent.Name
        $parentCommand = [string]$parent.CommandLine
    }
}
$fromWampDeck = $parentName -in @('explorer', 'cmd', 'wscript', 'cscript', 'WampDeck', 'conhost') -or
                $parentCommand -match 'panel\.ps1|launch-pro-window\.ps1|wampdeck-pro-hub\.ps1|wampdeck-pro-gui\.ps1|launch-frameworks\.ps1'
if ($fromWampDeck) {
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
