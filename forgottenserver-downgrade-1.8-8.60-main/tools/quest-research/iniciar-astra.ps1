$ErrorActionPreference = 'Stop'
$research = $PSScriptRoot
$client = (Resolve-Path "$research/../../../AstraClient-main").Path
$module = Join-Path $client 'modules/client_entergame/entergame.lua'
$executable = Join-Path $client 'AstraClient.exe'
$log = Join-Path $client 'otclientv8.log'
$results = Join-Path $research 'resultados'
$secret = "$env:LOCALAPPDATA/Server860Stack/alkurius-test/quest-research-secret.txt"
$pidFile = Join-Path $results 'astra-pid.txt'
Invoke-RestMethod 'http://127.0.0.1:8764/next' | Out-Null
if (Test-Path $pidFile) {
    $previous = Get-Process -Id ([int](Get-Content $pidFile)) -ErrorAction SilentlyContinue
    if ($previous -and $previous.Path -eq $executable) {
        $previous.CloseMainWindow() | Out-Null
        if (!$previous.WaitForExit(4000) -and !$previous.HasExited) {
            Stop-Process -InputObject $previous -ErrorAction SilentlyContinue
        }
    }
}

$profile = "$env:APPDATA/AstraClient/otclientv8/bot/QuestResearch"
New-Item -ItemType Directory -Force $profile | Out-Null
Copy-Item "$client/modules/game_bot/default_configs/QuestResearch/quest_research.lua" $profile
$original = [IO.File]::ReadAllBytes($module)
$marker = 'Quest Research: bootstrap loaded'
$count = @(Select-String -Path $log -SimpleMatch $marker -ErrorAction SilentlyContinue).Count
$runner = [IO.File]::ReadAllText("$research/astra-runner.lua")
try {
    [IO.File]::AppendAllText($module, [Environment]::NewLine + $runner)
    $env:ASTRA_QUEST_RESEARCH_LOCAL = [IO.File]::ReadAllText($secret).Trim()
    $process = Start-Process $executable -WorkingDirectory $client -PassThru
    $process.Id | Set-Content $pidFile
    for ($attempt=0; $attempt -lt 85; $attempt++) {
        if (@(Select-String -Path $log -SimpleMatch $marker).Count -gt $count) { return }
        if ($process.HasExited) { throw 'Astra cerró la sesión de investigación.' }
        Start-Sleep -Seconds 1
    }
    throw 'Astra no confirmó el inicio de la investigación.'
} finally {
    Remove-Item Env:ASTRA_QUEST_RESEARCH_LOCAL -ErrorAction SilentlyContinue
    [IO.File]::WriteAllBytes($module, $original)
}
