# Vuelve a generar los ZIP de descargas/ con los ficheros actuales de ..\instalador-ecosistema
# y apunta su version en descargas\version.json. Lanzalo antes de publicar (commit y push).
$ErrorActionPreference = "Stop"
$web = $PSScriptRoot
$inst = Join-Path (Split-Path $web -Parent) "instalador-ecosistema"
if (-not (Test-Path $inst)) { Write-Host "No encuentro $inst" -ForegroundColor Red; exit 1 }
$dest = Join-Path $web "descargas"
New-Item -ItemType Directory -Force -Path $dest | Out-Null

$win = "instalar_ecosistema.bat", "instalar_ecosistema.ps1", "README_instalacion.txt" | ForEach-Object { Join-Path $inst $_ }
$mac = "mac\instalar_ecosistema.sh", "mac\README_instalacion_mac.txt" | ForEach-Object { Join-Path $inst $_ }
foreach ($f in $win + $mac) { if (-not (Test-Path $f)) { Write-Host "Falta $f" -ForegroundColor Red; exit 1 } }

Compress-Archive -Path $win -DestinationPath (Join-Path $dest "instalador-ecosistema-windows.zip") -Force
Compress-Archive -Path $mac -DestinationPath (Join-Path $dest "instalador-ecosistema-mac.zip") -Force

$v = Get-Content (Join-Path $inst "VERSION")
$json = '{"version": "' + $v[0].Trim() + '", "fecha": "' + $v[1].Trim() + '"}'
[System.IO.File]::WriteAllText((Join-Path $dest "version.json"), $json)

Write-Host "Descargas actualizadas a la version $($v[0].Trim()) ($($v[1].Trim()))." -ForegroundColor Green
Write-Host "Falta publicar: git add -A, commit y push."
