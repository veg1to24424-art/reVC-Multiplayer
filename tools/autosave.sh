#!/usr/bin/env bash
# HUMAN-RUN SAFETY NET (Linux/Mac). ./tools/autosave.sh   -- commits every 2 min, pushes every 10.
cd "$(git rev-parse --show-toplevel)" || exit 1
last_push=$(date +%s)
while true; do
  sleep 120
  if [ -n "$(git status --porcelain)" ]; then
    git add -A -- . ':!*.img' ':!*.dff' ':!*.txd' ':!*.wav' ':!*.mp3' ':!*.ogg' ':!*.exe' ':!*.zip' 2>/dev/null
    git commit -q -m "WIP autosave $(date -Iseconds)" 2>/dev/null
    echo "saved $(date +%T)"
  fi
  if [ $(( $(date +%s) - last_push )) -ge 600 ]; then
    git push -q origin HEAD 2>/dev/null; last_push=$(date +%s); echo "pushed $(date +%T)"
  fi
done
