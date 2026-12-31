#!/usr/bin/env bash
set -e

SRC="$HOME/Downloads/dreamito-ai-export"
DST="/Users/leninjimenez/Documents/mobile_projects/dreamito/AIStudio"

if [ ! -d "$SRC" ]; then
  echo "No existe la carpeta: $SRC"
  exit 1
fi

rsync -av --delete "$SRC/" "$DST/"
git checkout ai-studio
git add AIStudio
git commit -m "feat(ai-studio): sync exported files $(date '+%Y-%m-%d %H:%M')"
git push
