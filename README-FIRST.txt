HOW TO USE THIS PACK (v3: for a weak PC; builds happen on GitHub, not on your computer)

1. Copy EVERYTHING in this folder into the ROOT of your reVC-Multiplayer repo (same folder as src/).
   (Show hidden files; .clinerules and .gitignore.additions start with a dot.)
2. Copy the lines from .gitignore.additions to the END of your repo's .gitignore, then delete it.
3. In a terminal in the repo:  git add -A  /  git commit -m "Add AI handoff system v3"  /  git push origin
4. Install GitHub CLI (winget install GitHub.cli), then run:  gh auth login
5. SAFETY NET: second terminal ->  powershell -ExecutionPolicy Bypass -File tools\autosave.ps1   (leave running)
6. Start OpenCode/Cline in the repo, paste the first prompt from docs/ai/PROMPTS.md ("Start / resume").
7. New session after a limit/crash? Same folder, paste the "After a session died" prompt.

You never need to edit these files. The AI maintains them.
