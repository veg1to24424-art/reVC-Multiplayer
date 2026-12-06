# HUMAN-RUN SAFETY NET. Run this in a spare terminal while you work with any AI:
#     powershell -ExecutionPolicy Bypass -File tools\autosave.ps1
# Every 2 minutes it commits any changes (so a dead AI session never loses work),
# and pushes to GitHub every 10 minutes. It does not need the AI to do anything.
param([int]$SaveMinutes = 2, [int]$PushMinutes = 10)
$root = git rev-parse --show-toplevel
Set-Location $root
$lastPush = Get-Date
Write-Host "Autosave running in $root  (Ctrl+C to stop)"
while ($true) {
  Start-Sleep -Seconds ($SaveMinutes * 60)
  if (git status --porcelain) {
    git add -A -- . ':!*.img' ':!*.dff' ':!*.txd' ':!*.wav' ':!*.mp3' ':!*.ogg' ':!*.exe' ':!*.zip' 2>$null
    git commit -q -m ("WIP autosave " + (Get-Date -Format s)) 2>$null
    Write-Host ("saved " + (Get-Date -Format T))
  }
  if (((Get-Date) - $lastPush).TotalMinutes -ge $PushMinutes) {
    git push -q origin HEAD 2>$null
    $lastPush = Get-Date
    Write-Host ("pushed " + (Get-Date -Format T))
  }
}
