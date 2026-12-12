# Dedicated background status service for the WampDeck panel.
# Produces a lock-free snapshot in a synchronized hashtable. The UI timer only
# reads plain strings/booleans from that snapshot; it never performs I/O.

$script:UiStatusSnapshot = [hashtable]::Synchronized(@{
    Ready = $false
    Updated = [datetime]::MinValue
    Status = $null
    HostsSynced = $null
    CaTrusted = $null
    Online = $null
    Timeouts = 0
    LastError = ''
})

function Start-WampDeckStatusService {
    if ($script:StatusRunspace) { return }

    $cfg = @{
        HttpPort = [int]$HttpPort
        HttpsPort = [int]$HttpsPort
        MysqlPort = [int]$MysqlPort
        MailpitUiPort = [int]$MailpitUiPort
        RedisPort = [int]$RedisPort
        MemcachedPort = [int]$MemcachedPort
        PhpWorkers = [int]$State.phpWorkers
        PhpPorts = @($PhpPoolPorts.Values | ForEach-Object { $_ })
        PhpExpectedTotal = [int](($PhpPoolPorts.Values | ForEach-Object { @($_).Count } | Measure-Object -Sum).Sum)
        WebServer = [string]$State.webServer
        MailpitEnabled = [bool]$State.mailpit
        RedisEnabled = [bool]$State.redis
        MemcachedEnabled = [bool]$State.memcached
        SslEnabled = [bool]$State.ssl
        HostsFile = [string]$HostsFile
        WwwDir = [string]$WwwDir
        CaCert = [string]$SslCaCert
    }

    # This runs only inside the dedicated runspace. One reusable probe runspace
    # is used per check with a hard 1500 ms timeout; a hanging probe is stopped
    # and recreated instead of ever blocking the UI thread.
    $checkScript = @'
$listening = @{}
foreach ($line in @(& netstat.exe -ano -p TCP 2>$null)) {
    if ($line -match 'LISTENING') {
        $parts = ($line -split '\s+') | Where-Object { $_ }
        if ($parts.Count -ge 2 -and $parts[1] -match ':(\d+)$') {
            $listening[[int]$Matches[1]] = $true
        }
    }
}
function Has-Port([int]$p) { return $listening.ContainsKey($p) }
function Has-Proc([string]$n) { return @(Get-Process -Name $n -ErrorAction SilentlyContinue).Count -gt 0 }

$webRunning = if ($Cfg.WebServer -eq 'apache') { (Has-Proc 'httpd') -and (Has-Port $Cfg.HttpPort) }
              else { (Has-Proc 'nginx') -and (Has-Port $Cfg.HttpPort) }
$phpAlive = 0
foreach ($port in @($Cfg.PhpPorts)) { if (Has-Port ([int]$port)) { $phpAlive++ } }
$phpExpected = [int]$Cfg.PhpExpectedTotal
if ($phpExpected -le 0) { $phpExpected = [int]$Cfg.PhpWorkers * 2 }
$status = [pscustomobject]@{
    WebServer = $Cfg.WebServer
    WebRunning = [bool]$webRunning
    HttpPort = [int]$Cfg.HttpPort
    HttpsPort = [int]$Cfg.HttpsPort
    MysqlRunning = (Has-Port $Cfg.MysqlPort)
    MysqlPort = [int]$Cfg.MysqlPort
    PhpAlive = [int]$phpAlive
    PhpExpected = [int]$phpExpected
    MailpitRunning = (Has-Port $Cfg.MailpitUiPort)
    RedisRunning = (Has-Port $Cfg.RedisPort)
    MemcachedRunning = (Has-Port $Cfg.MemcachedPort)
}

$hostsSynced = $null
try {
    $text = [System.IO.File]::ReadAllText($Cfg.HostsFile)
    $projects = @(Get-ChildItem -LiteralPath $Cfg.WwwDir -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -notlike '.*' -and $_.Name -ne 'panel' })
    $lines = @($text -split "`r?`n" | ForEach-Object { $_.Trim() })
    $missing = 0
    foreach ($p in $projects) {
        foreach ($suffix in @('.localhost', '.test')) {
            $hostName = $p.Name + $suffix
            $found = $false
            foreach ($line in $lines) {
                if ($line -match ('^\s*127\.0\.0\.1\s+' + [regex]::Escape($hostName) + '\s*$')) { $found = $true; break }
            }
            if (-not $found) { $missing++ }
        }
    }
    $hostsSynced = ($missing -eq 0)
} catch { }

$caTrusted = $null
try {
    if ($Cfg.SslEnabled -and $Cfg.CaCert -and (Test-Path $Cfg.CaCert)) {
        $caTrusted = $false
        $cert = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2($Cfg.CaCert)
        $thumb = $cert.Thumbprint
        $store = New-Object System.Security.Cryptography.X509Certificates.X509Store('Root','CurrentUser')
        $store.Open('ReadOnly')
        foreach ($c in $store.Certificates) { if ($c.Thumbprint -eq $thumb) { $caTrusted = $true; break } }
        $store.Close()
        $cert.Dispose()
    }
} catch { }

$online = $null
try {
    $client = New-Object System.Net.Sockets.TcpClient
    $task = $client.ConnectAsync('1.1.1.1', 53)
    $online = $task.Wait(700) -and $client.Connected
    $client.Dispose()
} catch { }

[pscustomobject]@{ Status = $status; HostsSynced = $hostsSynced; CaTrusted = $caTrusted; Online = $online }
'@

    $rs = [powershell]::Create()
    $rs.Runspace.Name = 'WampDeckStatusPoller'
    [void]$rs.Runspace.SessionStateProxy.SetVariable('Snapshot', $script:UiStatusSnapshot)
    [void]$rs.Runspace.SessionStateProxy.SetVariable('Cfg', $cfg)
    [void]$rs.Runspace.SessionStateProxy.SetVariable('CheckScript', $checkScript)
    [void]$rs.AddScript({
        function New-Probe {
            $p = [powershell]::Create()
            [void]$p.Runspace.SessionStateProxy.SetVariable('Cfg', $Cfg)
            [void]$p.AddScript($CheckScript)
            return $p
        }
        $probe = New-Probe
        while ($true) {
            Start-Sleep -Milliseconds 2500
            $sw = [System.Diagnostics.Stopwatch]::StartNew()
            $async = $probe.BeginInvoke()
            if (-not $async.AsyncWaitHandle.WaitOne(1500)) {
                try { $probe.Stop() } catch { }
                try { $probe.Dispose() } catch { }
                $probe = New-Probe
                $Snapshot['Timeouts'] = [int]$Snapshot['Timeouts'] + 1
                $Snapshot['LastError'] = 'status probe timed out (>1500 ms)'
                continue
            }
            $result = @()
            try { $result = @($probe.EndInvoke($async)) } catch { }
            $probe.Commands.Clear()
            [void]$probe.AddScript($CheckScript)
            $sw.Stop()
            if ($sw.ElapsedMilliseconds -gt 1500) { $Snapshot['Timeouts'] = [int]$Snapshot['Timeouts'] + 1 }
            if ($result.Count -gt 0 -and $result[0]) {
                $r = $result[0]
                $Snapshot['Status'] = $r.Status
                $Snapshot['HostsSynced'] = $r.HostsSynced
                $Snapshot['CaTrusted'] = $r.CaTrusted
                $Snapshot['Online'] = $r.Online
                $Snapshot['Ready'] = $true
                $Snapshot['Updated'] = Get-Date
                $Snapshot['LastError'] = ''
            }
        }
    })
    $script:StatusRunspace = $rs
    $script:StatusAsync = $rs.BeginInvoke()
}

function Stop-WampDeckStatusService {
    if (-not $script:StatusRunspace) { return }
    try { $script:StatusRunspace.Stop() } catch { }
    try { $script:StatusRunspace.Dispose() } catch { }
    $script:StatusRunspace = $null
    $script:StatusAsync = $null
}
