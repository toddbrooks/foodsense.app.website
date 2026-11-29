#!/usr/bin/env bash
# Converts the WebsiteScreenshots PNGs (light-<name>.png, dark-<name>.png) into the site's images/<name>-<theme>.jpg,
# at half the simulator's pixel width. Needs ImageMagick.
set -euo pipefail
src="${1:?usage: $0 <folder with light-*.png and dark-*.png>}"
out="$(cd "$(dirname "$0")/.." && pwd)/images"
mkdir -p "$out"
for f in "$src"/light-*.png "$src"/dark-*.png; do
  [ -e "$f" ] || continue
  base="$(basename "$f" .png)"; theme="${base%%-*}"; name="${base#*-}"
  magick "$f" -resize 603x -strip -interlace JPEG -quality 82 -sampling-factor 4:2:0 "$out/$name-$theme.jpg"
  echo "$name-$theme.jpg"
done
