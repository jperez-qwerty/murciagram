#!/usr/bin/env bash
# Genera las variantes responsive de cada foto de assets/raw en assets/img:
#   <nombre>-mobile.jpg   → 400 px de ancho  (móviles, <picture> con width <= 600px)
#   <nombre>-desktop.jpg  → 1000 px de ancho (resto de pantallas)
# Requiere ImageMagick (comando `magick`; si solo existe la versión 6 usa `convert`).
set -euo pipefail

cd "$(dirname "$0")/.."

RAW="assets/raw"
OUT="assets/img"

if command -v magick >/dev/null 2>&1; then
  IM=(magick)
elif command -v convert >/dev/null 2>&1; then
  IM=(convert)
else
  echo "ERROR: ImageMagick no está instalado (no se encuentra 'magick' ni 'convert')." >&2
  exit 1
fi

mkdir -p "$OUT"
shopt -s nullglob nocaseglob

count=0
for f in "$RAW"/*.{jpg,jpeg,png,webp}; do
  name="$(basename "${f%.*}")"
  # ">" = solo reduce, nunca amplía una imagen original más pequeña
  "${IM[@]}" "$f" -auto-orient -strip -resize "400x>"  -quality 72 -interlace Plane "$OUT/$name-mobile.jpg"
  "${IM[@]}" "$f" -auto-orient -strip -resize "1000x>" -quality 82 -interlace Plane "$OUT/$name-desktop.jpg"
  echo "✔ $name → $name-mobile.jpg + $name-desktop.jpg"
  count=$((count + 1))
done

if [ "$count" -eq 0 ]; then
  echo "No hay imágenes en $RAW (jpg, jpeg, png o webp)." >&2
  exit 1
fi
echo "Listo: $count foto(s) procesadas en $OUT/"
