# Skill: build & check using GitHub Actions (the dev PC cannot compile)

## One-time (human does this)
- Install GitHub CLI (`winget install GitHub.cli`), then run `gh auth login` and follow the prompts.

## Loop (AI does this)
1. Make a small change. Commit. `git push origin <branch>`.
2. Find the run:      `gh run list --branch <branch> --limit 3`
3. Watch it:          `gh run watch <run-id>`
4. If it failed:      `gh run view <run-id> --log-failed`   (read the real error; do not guess)
5. Fix, commit, push, repeat. Journal each attempt: `tools/checkpoint "FAILED: CI error ..."`.
6. When green, journal `DONE: CI green for <what>`.

## Notes
- Builds are slow (minutes). While waiting, do not start unrelated work; journal and wait.
- Do not trigger many runs for tiny tweaks. Batch related fixes. Windows runners cost more of the
  free minutes on private repos (public repos are free) — check the repo visibility before heavy use.
- Never upload game assets as artifacts. Artifacts = our built binaries only.
- If `gh` is missing or not logged in: tell the human exactly what to run; don't try workarounds.
