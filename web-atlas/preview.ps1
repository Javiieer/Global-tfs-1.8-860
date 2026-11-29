param(
    [ValidateRange(1024, 65535)]
    [int]$Port = 8096,
    [string]$PhpPath
)

$ErrorActionPreference = 'Stop'
$myaac = (Resolve-Path (Join-Path $PSScriptRoot '../MyAAC/myaac-1.9.7')).Path
$localConfig = Join-Path $myaac 'config.local.php'
$theme = Join-Path $myaac 'templates/global-atlas-world'
if (!(Test-Path -LiteralPath $localConfig -PathType Leaf)) {
    throw 'La vista previa requiere la instalación local de MyAAC configurada.'
}
if (!$PhpPath) {
    $php = Get-Command php -CommandType Application -ErrorAction SilentlyContinue
    if ($php) { $PhpPath = $php.Source }
    else {
        $listener = Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($listener) {
            $process = Get-Process -Id $listener.OwningProcess -ErrorAction SilentlyContinue
            if ($process.ProcessName -eq 'php') { $PhpPath = $process.Path }
        }
    }
}
if (!$PhpPath) { throw 'Indica la ruta a php.exe con -PhpPath.' }
if (Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue) {
    throw "El puerto $Port está ocupado. Elige otro con -Port."
}

$previewRoot = Join-Path ([IO.Path]::GetTempPath()) "global-atlas-myaac-$Port-$PID"
New-Item -ItemType Directory -Path $previewRoot | Out-Null
robocopy $myaac $previewRoot /E /XD global-atlas-world php_sessions logs /XF config.local.php /NFL /NDL /NJH /NJS /NC /NS /NP | Out-Null
if ($LASTEXITCODE -gt 7) { throw "No se pudo preparar la copia local de MyAAC. Código $LASTEXITCODE." }
New-Item -ItemType Directory -Path (Join-Path $previewRoot 'system/php_sessions'), (Join-Path $previewRoot 'system/logs') | Out-Null
New-Item -ItemType Junction -Path (Join-Path $previewRoot 'templates/global-atlas-world') -Target $theme | Out-Null

$configPath = $localConfig.Replace('\', '/').Replace("'", "\'")
$url = "http://127.0.0.1:$Port"
$rewriteConfig = "<?php require '$configPath'; " + '$config' + "['site_url'] = '$url';"
[IO.File]::WriteAllText((Join-Path $previewRoot 'config.local.php'), $rewriteConfig)
$index = Join-Path $previewRoot 'index.php'
$entry = "require_once SYSTEM . 'template.php';"
$source = [IO.File]::ReadAllText($index)
if (!$source.Contains($entry)) { throw 'La entrada local de MyAAC difiere de la esperada en 1.9.7.' }
$override = "setting(['core.template', 'global-atlas-world']);`nsetting(['core.template_allow_change', false]);`n"
[IO.File]::WriteAllText($index, $source.Replace($entry, $override + $entry))

Write-Host "Vista previa local en $url/   |   Ctrl+C para cerrar"
$previousLogDirectory = $env:GLOBAL_ATLAS_RAID_LOG_DIR
if (!$previousLogDirectory -and $env:LOCALAPPDATA) {
    $stackDirectory = Join-Path $env:LOCALAPPDATA 'Server860Stack'
    if (Test-Path -LiteralPath $stackDirectory -PathType Container) {
        $env:GLOBAL_ATLAS_RAID_LOG_DIR = $stackDirectory
    }
}
Push-Location $previewRoot
try {
    & $PhpPath -S "127.0.0.1:$Port" -t $previewRoot (Join-Path $PSScriptRoot 'preview-router.php')
}
finally {
    Pop-Location
    $env:GLOBAL_ATLAS_RAID_LOG_DIR = $previousLogDirectory
}
