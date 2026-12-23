# Vuelve a generar los ZIP de descargas/ con los ficheros actuales de ..\instalador-ecosistema
# y apunta su version en descargas\version.json y en index.html. Lo lanza solo el hook post-commit
# del instalador (y su pre-push sube la web); a mano, solo si ese hook no esta activo.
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

# La misma version en el texto de index.html (el que se ve si la pagina no llega a leer version.json).
# Sin acentos en este fichero: PowerShell 5.1 lo lee como ANSI. La o con tilde va como [char]0xF3.
$f = $v[1].Trim().Split('-')
$texto = 'Versi' + [char]0xF3 + 'n ' + $v[0].Trim() + ' ' + [char]0xB7 + ' ' + $f[2] + '/' + $f[1] + '/' + $f[0]
$index = Join-Path $web "index.html"
$utf8 = New-Object System.Text.UTF8Encoding $false
$html = [System.IO.File]::ReadAllText($index, $utf8)
$nuevo = [regex]::Replace($html, '(<span data-version>)[^<]*(</span>)', { param($m) $m.Groups[1].Value + $texto + $m.Groups[2].Value })
if ($nuevo -ne $html) { [System.IO.File]::WriteAllText($index, $nuevo, $utf8) }

Write-Host "Descargas actualizadas a la version $($v[0].Trim()) ($($v[1].Trim()))." -ForegroundColor Green
Write-Host "Falta publicar: git add -A, commit y push."
