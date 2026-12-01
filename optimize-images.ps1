# Versión para Windows (PowerShell) de optimize-images.sh
# Genera <nombre>-mobile.jpg (400 px) y <nombre>-desktop.jpg (1000 px) en assets/img
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")

$raw = "assets/raw"
$out = "assets/img"

if (-not (Get-Command magick -ErrorAction SilentlyContinue)) {
    Write-Error "ImageMagick no está instalado (no se encuentra el comando 'magick')."
}

New-Item -ItemType Directory -Force -Path $out | Out-Null

$files = Get-ChildItem -Path $raw -File | Where-Object { $_.Extension -match '^\.(jpe?g|png|webp)$' }
if (-not $files) { Write-Error "No hay imágenes en $raw (jpg, jpeg, png o webp)." }

foreach ($f in $files) {
    magick $f.FullName -auto-orient -strip -resize "400x>"  -quality 72 -interlace Plane "$out/$($f.BaseName)-mobile.jpg"
    magick $f.FullName -auto-orient -strip -resize "1000x>" -quality 82 -interlace Plane "$out/$($f.BaseName)-desktop.jpg"
    Write-Host "OK $($f.BaseName) -> $($f.BaseName)-mobile.jpg + $($f.BaseName)-desktop.jpg"
}
Write-Host "Listo: $($files.Count) foto(s) procesadas en $out/"
