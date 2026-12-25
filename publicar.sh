#!/bin/zsh
# Sube el feed reescribiendo el historial (sin audios antiguos acumulados).
cd "$(dirname "$0")" || exit 1
git checkout -q --orphan nueva_$$ && git add -A && git commit -q -m "feed" && git push -f origin HEAD:main && git branch -q -M main
