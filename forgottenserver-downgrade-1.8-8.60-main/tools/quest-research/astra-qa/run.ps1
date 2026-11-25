[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$ClientCopy,
    [Parameter(Mandatory)][string]$Suite,
    [Parameter(Mandatory)][string]$Routes,
    [Parameter(Mandatory)][string]$Account,
    [Parameter(Mandatory)][string]$PasswordFile,
    [string]$Case,
    [switch]$Wait,
    [ValidateRange(5, 300)][int]$LoginTimeoutSeconds = 30,
    [ValidateRange(1, 86400)][int]$TimeoutSeconds = 900,
    [string]$ReportDirectory
)

$ErrorActionPreference = 'Stop'
$client = (Resolve-Path -LiteralPath $ClientCopy).Path
$exe = (Resolve-Path -LiteralPath (Join-Path $client 'AstraClient.exe')).Path
$entry = Join-Path $client 'modules/client_entergame/entergame.lua'
$init = [IO.File]::ReadAllText((Join-Path $client 'init.lua'))
$appName = [regex]::Match($init, '(?m)^\s*APP_NAME\s*=\s*"([a-zA-Z0-9_-]+)"').Groups[1].Value
if (!$appName -or $appName -eq 'otclientv8') {
    throw 'Use a dedicated Astra copy with a separate APP_NAME in init.lua.'
}
$listeners = @(Get-NetTCPConnection -State Listen -LocalPort 7571,7572 -ErrorAction SilentlyContinue |
    Where-Object LocalAddress -eq '127.0.0.1')
if ($listeners.Count -ne 2 -or ($listeners.OwningProcess | Select-Object -Unique | Measure-Object).Count -ne 1) {
    throw 'One isolated Mateuz process must listen on both 127.0.0.1:7571 and 127.0.0.1:7572.'
}
$runtime = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'runtime.lua') -Raw
$routeSource = Get-Content -LiteralPath $Routes -Raw
$suiteSource = Get-Content -LiteralPath $Suite -Raw
$runtime = [regex]::Replace($runtime, '-- @(ROUTES|SUITE)@', {
    param($marker)
    if ($marker.Groups[1].Value -eq 'ROUTES') { return $routeSource }
    return $suiteSource
})
$runId = [Guid]::NewGuid().ToString('N')
$log = Join-Path $client "$appName.log"
$encoding = [Text.UTF8Encoding]::new($false)
if (!$ReportDirectory) { $ReportDirectory = Join-Path $client 'qa-runs' }
if ($Wait) { $ReportDirectory = (New-Item -ItemType Directory -Path $ReportDirectory -Force).FullName }
$report = Join-Path $ReportDirectory "$runId.json"
$evidence = Join-Path $ReportDirectory "$runId.log"
$process = $null
$ready = $false
$runError = $null
$lock = [IO.File]::Open((Join-Path $client '.astra-qa.lock'), 'OpenOrCreate', 'ReadWrite', 'None')
try {
    if (Get-CimInstance Win32_Process -Filter "Name='AstraClient.exe'" | Where-Object ExecutablePath -eq $exe) {
        throw 'Close the dedicated Astra copy before starting another suite.'
    }
    $original = [IO.File]::ReadAllBytes($entry)
    if ($encoding.GetString($original).Contains('-- Loaded by run.ps1 in a dedicated client copy.')) {
        throw 'Restore the clean entergame.lua in the dedicated Astra copy before retrying.'
    }

    $start = [Diagnostics.ProcessStartInfo]::new($exe)
    $start.WorkingDirectory = $client
    $start.UseShellExecute = $false
    $start.CreateNoWindow = $true
    $start.WindowStyle = [Diagnostics.ProcessWindowStyle]::Hidden
    $start.EnvironmentVariables['MATEUZ_ASTRA_QA'] = '1'
    $start.EnvironmentVariables['MATEUZ_ASTRA_TEST_ACCOUNT'] = $Account
    $start.EnvironmentVariables['MATEUZ_ASTRA_TEST_PASSWORD'] = (Get-Content -LiteralPath $PasswordFile -Raw).Trim()
    $start.EnvironmentVariables['MATEUZ_ASTRA_TEST_RUN'] = $runId
    $start.EnvironmentVariables['MATEUZ_ASTRA_TEST_CASE'] = [string]$Case
    $start.EnvironmentVariables['MATEUZ_ASTRA_TEST_LOGIN_TIMEOUT'] = [string]$LoginTimeoutSeconds
    try {
        [IO.File]::AppendAllText($entry, [Environment]::NewLine + $runtime, $encoding)
        $process = [Diagnostics.Process]::Start($start)
        for ($i = 0; $i -lt 100; $i++) {
            if ($process.HasExited) { $runError = 'client_exited_during_startup'; break }
            if ((Test-Path -LiteralPath $log) -and
                (Select-String -LiteralPath $log -SimpleMatch "QUESTQA client READY $runId" -Quiet)) {
                $ready = $true
                break
            }
            Start-Sleep -Milliseconds 500
        }
        if (!$ready -and !$runError) { $runError = 'startup_timeout' }
    } finally {
        [IO.File]::WriteAllBytes($entry, $original)
        $start.EnvironmentVariables.Remove('MATEUZ_ASTRA_TEST_PASSWORD')
    }

    if ($ready -and !$Wait) {
        return [pscustomobject]@{ ProcessId = $process.Id; Log = $log; Run = $runId }
    }
    if (!$Wait) { throw "Astra startup failed ($runError). See $log." }

    $end = $null
    $cases = @()
    $marker = "QUESTQA run $runId"
    $clock = [Diagnostics.Stopwatch]::StartNew()
    while (!$runError) {
        if (Select-String -LiteralPath $log -SimpleMatch "$marker END " -Quiet) { break }
        if ($process.HasExited) { $runError = 'client_exited'; break }
        if ($clock.Elapsed.TotalSeconds -ge $TimeoutSeconds) { $runError = 'run_timeout'; break }
        Start-Sleep -Milliseconds 500
    }
    if (Test-Path -LiteralPath $log) {
        foreach ($line in (Select-String -LiteralPath $log -SimpleMatch "$marker " | ForEach-Object Line)) {
            if ($line -match "$marker (CASE|END) (\{.*\})$") {
                $payload = ConvertFrom-Json -InputObject $Matches[2]
                if ($Matches[1] -eq 'END') { $end = $payload } else { $cases += $payload }
            }
        }
    }
    if (!$runError -and (!$end -or ($end.passed + $end.failed) -ne $cases.Count -or
        ($end.status -ne 'ERROR' -and $end.expected -ne $cases.Count))) {
        $runError = 'incomplete_report'
    }
    if ($ready) {
        $capture = $false
        Get-Content -LiteralPath $log | ForEach-Object {
            if ($_.Contains("QUESTQA client READY $runId")) { $capture = $true }
            if ($capture -and $_.Contains('QUESTQA ')) { $_ }
            if ($_.Contains("$marker END ")) { $capture = $false }
        } | Set-Content -LiteralPath $evidence -Encoding UTF8
    }
    $result = [pscustomobject]@{
        Run = $runId
        Suite = Split-Path -Leaf $Suite
        Status = if ($runError) { 'ERROR' } else { $end.status }
        Reason = if ($runError) { $runError } else { $end.reason }
        Expected = if ($end) { $end.expected } else { $null }
        Cases = $cases
        Log = if ($ready) { $evidence } else { $log }
        Report = $report
    }
    $result | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $report -Encoding UTF8
    if ($result.Status -ne 'PASS') { throw "Astra suite $($result.Status). See $report." }
    $result
} finally {
    try {
        if ($process -and ($Wait -or !$ready) -and !$process.HasExited) {
            if (!$process.CloseMainWindow() -or !$process.WaitForExit(3000)) {
                Stop-Process -InputObject $process -ErrorAction SilentlyContinue
                $null = $process.WaitForExit(3000)
            }
        }
    } finally {
        $lock.Dispose()
    }
}
