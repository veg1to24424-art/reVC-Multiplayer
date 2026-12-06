#!/usr/bin/env bash
# Appends a line to the journal and commits everything. Safe to run often.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
echo "$(date '+%Y-%m-%d %H:%M:%S') | $*" >> docs/ai/JOURNAL.md
git add -A -- . ':!*.img' ':!*.dff' ':!*.txd' ':!*.wav' ':!*.mp3' ':!*.ogg' ':!*.exe' ':!*.zip' 2>/dev/null
git commit -q -m "checkpoint: $*" 2>/dev/null
echo "checkpoint saved: $*"
