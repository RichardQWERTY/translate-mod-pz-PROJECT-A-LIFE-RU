#!/usr/bin/env bash
# Собирает два артефакта в dist/:
#   ProjectALifeNPCs-RU.zip — ручная установка в Zomboid/mods
#   ProjectALifeRU.zip      — раскладка для загрузки в Steam Workshop
set -euo pipefail
cd "$(dirname "$0")"

MOD=ProjectALifeNPCs-RU
WS=ProjectALifeRU
DIST="$(cd .. && pwd)/dist"

rm -rf "$DIST" pkg
mkdir -p "$DIST" "pkg/$WS/Contents/mods"

# 1. мод: mod.info + перевод + poster
cp -r "$MOD" "pkg/$MOD"
cp preview.png "pkg/$MOD/42.20/poster.png"

# 2. раскладка мастерской
cp -r "pkg/$MOD" "pkg/$WS/Contents/mods/$MOD"
cp preview.png "pkg/$WS/preview.png"
cp workshop.txt "pkg/$WS/workshop.txt"
cp READ-ME-FIRST.txt "pkg/$WS/READ-ME-FIRST.txt"

# 3. архивы
cp READ-ME-FIRST.txt "pkg/READ-ME-FIRST.txt"
(cd pkg && zip -qr "$DIST/$MOD.zip" "$MOD" READ-ME-FIRST.txt)
(cd pkg && zip -qr "$DIST/$WS.zip" "$WS")

rm -rf pkg
echo "готово:"
ls -lh "$DIST"
