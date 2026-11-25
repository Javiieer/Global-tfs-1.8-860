[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$ClientCopy,
    [Parameter(Mandatory)][string]$Suite,
    [Parameter(Mandatory)][string]$Routes,
    [Parameter(Mandatory)][string]$Account,
    [Parameter(Mandatory)][string]$PasswordFile
)

$ErrorActionPreference = 'Stop'
$client = (Resolve-Path -LiteralPath $ClientCopy).Path
$exe = Join-Path $client 'AstraClient.exe'
$entry = Join-Path $client 'modules/client_entergame/entergame.lua'
$init = [IO.File]::ReadAllText((Join-Path $client 'init.lua'))
$appName = [regex]::Match($init, '(?m)^\s*APP_NAME\s*=\s*"([a-zA-Z0-9_-]+)"').Groups[1].Value
if (!$appName -or $appName -eq 'otclientv8') {
    throw 'Use a dedicated Astra copy with a separate APP_NAME in init.lua.'
}
if (Get-Process -Name AstraClient -ErrorAction SilentlyContinue | Where-Object Path -eq $exe) {
    throw 'Close the dedicated Astra copy before starting another suite.'
}
foreach ($port in @(7571,7572)) {
    if (!(Get-NetTCPConnection -State Listen -LocalPort $port -ErrorAction SilentlyContinue | Where-Object LocalAddress -eq '127.0.0.1')) {
        throw "The isolated Mateuz server is not listening on 127.0.0.1:$port."
    }
}
$runtime = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'runtime.lua') -Raw
$routeSource = Get-Content -LiteralPath $Routes -Raw
$suiteSource = Get-Content -LiteralPath $Suite -Raw
$runtime = $runtime.Replace('-- @ROUTES@', $routeSource).Replace('-- @SUITE@', $suiteSource)
$original = [IO.File]::ReadAllBytes($entry)
$runId = [Guid]::NewGuid().ToString('N')
$log = Join-Path $client "$appName.log"
$encoding = [Text.UTF8Encoding]::new($false)
try {
    [IO.File]::AppendAllText($entry, [Environment]::NewLine + $runtime, $encoding)
    $env:MATEUZ_ASTRA_QA = '1'
    $env:MATEUZ_ASTRA_TEST_ACCOUNT = $Account
    $env:MATEUZ_ASTRA_TEST_PASSWORD = (Get-Content -LiteralPath $PasswordFile -Raw).Trim()
    $env:MATEUZ_ASTRA_TEST_RUN = $runId
    $process = Start-Process -FilePath $exe -WorkingDirectory $client -WindowStyle Hidden -PassThru
    for ($i=0; $i -lt 100; $i++) {
        if ($process.HasExited) { throw 'Astra exited during startup.' }
        if ((Test-Path -LiteralPath $log) -and
            (Select-String -LiteralPath $log -SimpleMatch "QUESTQA client READY $runId" -Quiet)) {
            [pscustomobject]@{ ProcessId=$process.Id; Log=$log; Run=$runId }
            return
        }
        Start-Sleep -Milliseconds 500
    }
    throw "Astra did not enter the suite. See $log."
} finally {
    Remove-Item Env:MATEUZ_ASTRA_QA,Env:MATEUZ_ASTRA_TEST_ACCOUNT,Env:MATEUZ_ASTRA_TEST_PASSWORD,Env:MATEUZ_ASTRA_TEST_RUN -ErrorAction SilentlyContinue
    [IO.File]::WriteAllBytes($entry, $original)
}
