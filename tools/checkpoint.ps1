param([Parameter(Mandatory=$true)][string]$Message)
# Appends a line to the journal and commits everything (code + notes). Safe to run often.
$root = git rev-parse --show-toplevel
Set-Location $root
$line = "{0} | {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Message
Add-Content -Path "docs/ai/JOURNAL.md" -Value $line
git add -A -- . ':!*.img' ':!*.dff' ':!*.txd' ':!*.wav' ':!*.mp3' ':!*.ogg' ':!*.exe' ':!*.zip' 2>$null
git commit -q -m "checkpoint: $Message" 2>$null
Write-Host "checkpoint saved: $Message"
