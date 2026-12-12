# PERMANENT PROJECT RULE (do not change without owner approval):
# Every top-level WampDeck window must be exactly the same client size as the
# main panel: 940 x 668. No window may be bigger or smaller.
# New windows call Set-WampDeckFormSize; never set Size/ClientSize directly.

$script:WampDeckMainWidth = 940
$script:WampDeckMainHeight = 668

function Get-WampDeckMainSize {
    return New-Object System.Drawing.Size($script:WampDeckMainWidth, $script:WampDeckMainHeight)
}

function Set-WampDeckFormSize {
    param([Parameter(Mandatory = $true)]$Form)
    $Form.ClientSize = Get-WampDeckMainSize
    # The layout is designed only for 940 x 668. Maximizing leaves a large
    # empty area and breaks alignment, so keep every window at its fixed size.
    $Form.MaximizeBox = $false
    $Form.WindowState = [System.Windows.Forms.FormWindowState]::Normal
}

# Every WampDeck / Pro window uses the same branded icon, never the default
# PowerShell logo. Path is resolved at call time because $Root is set after
# this file is dot-sourced in a few launchers.
function Get-WampDeckAppIcon {
    $path = Join-Path $Root 'assets\wampdeck.ico'
    if (-not (Test-Path $path)) { return $null }
    try { return New-Object System.Drawing.Icon -ArgumentList $path } catch { return $null }
}

function Set-WampDeckFormIcon {
    param([Parameter(Mandatory = $true)]$Form)
    $icon = Get-WampDeckAppIcon
    if ($null -ne $icon) { $Form.Icon = $icon }
}
