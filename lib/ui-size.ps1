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
}
