# AGENTS.md — reVC-Multiplayer

You are working on a native multiplayer mod for reVC (open-source GTA Vice City
reimplementation). You have NO memory of earlier sessions. These files are your memory.
IMPORTANT: your session can be CUT OFF AT ANY MOMENT (free-tier limits). The previous
session may have died mid-task without saving notes. Work so that dying is harmless.

## 1. START OF EVERY SESSION (mandatory, in this order)
1. Read `docs/ai/HANDOFF.md` (the "resume here" note)
2. Read the LAST 40 LINES of `docs/ai/JOURNAL.md`
3. Run `git status`, `git diff --stat`, `git log -10 --oneline`
   - Commits named "WIP autosave" are normal: a background script saves work automatically.
   - A journal line `STARTED:` with no matching `DONE:`/`FAILED:` means the last session
     was cut off mid-step. Follow `docs/ai/skills/recover-from-crash.md`.
4. Read `docs/ai/TASKS.md`, `docs/ai/PROJECT_STATE.md`, `docs/ai/DECISIONS.md`, `docs/ai/PITFALLS.md`
5. Before touching build files or platform code, read `docs/ai/PLATFORMS.md`
6. Write your first journal line: `tools/checkpoint` (see section 2) saying the session began.

## 2. WORK LOOP — "journal before, journal after" (this is what survives a cutoff)
For EVERY small step (one file group / one function / one build attempt):
1. BEFORE: run `tools/checkpoint "STARTED: <what you are about to do and why>"`
2. Do the step (keep it small: ~10 minutes of work max)
3. AFTER: run `tools/checkpoint "DONE: <what changed, which files>"`
   or `tools/checkpoint "FAILED: <what went wrong, error text, what you tried>"`
   or `tools/checkpoint "WALL: <what blocks you / what you think next>"`
`tools/checkpoint` appends a timestamped line to `docs/ai/JOURNAL.md` and makes a git commit.
(Windows: `tools\checkpoint.ps1 "msg"`   Linux/Mac: `tools/checkpoint.sh "msg"`)
If the script is unavailable, append the line to JOURNAL.md by hand and run git commit.

Also: whenever your context feels long, you see rate-limit / token warnings, or you've been
going a long time, STOP and rewrite `docs/ai/HANDOFF.md` right away (template inside it).
Do not wait for a "natural end". There may not be one.

## 3. PROJECT GOAL
Smooth, professional multiplayer (FiveM / GTA Online quality): synced players, vehicles and
NPCs, no rubber banding. Cross-platform: every platform reVC supports. Server devs script
servers in Lua with HTML/CSS-style UI (RmlUi). See `docs/ai/ARCHITECTURE.md`.

## 4. RULES
- THE DEV PC IS TOO WEAK TO COMPILE (old dual-core CPU, 8 GB RAM). Do NOT install Visual Studio and
  do NOT run full local builds. Builds happen on GitHub Actions (free cloud machines):
  push your branch, then check the result (see `docs/ai/skills/build-with-github-actions.md`).
  A step is only DONE after the CI build is green. Never say "builds" without a green run.
- Do not invent build commands. Take them from the repo's README / existing `.github/workflows` /
  premake or CMake files, and record what you find in PLATFORMS.md.
- ONE small task at a time from `docs/ai/TASKS.md`. No big rewrites. No drive-by refactors.
- Branch per task: `git checkout -b feat/<short-name>`. Never commit straight to `miami`.
- Multiplayer code goes in its own folders (`src/multiplayer/`, `src/server/`); hooks into
  original game code are minimal and guarded by `#ifdef REVC_MULTIPLAYER`.
  Single-player must keep working.
- Do NOT edit submodules (`librw`, `ogg`, `opus`, `opusfile`) internals.
- Do NOT commit game assets (models, textures, audio, .img, .dat...). Code only.
- Do NOT add a dependency without recording why in `docs/ai/DECISIONS.md`.
- No platform-specific APIs (Windows.h etc.) outside a platform layer / `#ifdef`.
- New source files must be added to the build system for ALL platforms.
- Never claim something works unless you built and ran it. Otherwise write "UNTESTED".
- Never delete or rewrite large chunks of working code without a journal line explaining why.
- Never "fix" by disabling tests, silencing errors, or deleting features. Find the cause.
- When you make a mistake or learn a trap, add one line to `docs/ai/PITFALLS.md`.
- If unsure or blocked: write it under "Blocked" in TASKS.md, journal a `WALL:` line, and stop.
- Follow `docs/ai/CODING_STANDARDS.md`. Keep the protocol in `docs/ai/PROTOCOL.md` current.

## 5. END OF SESSION (do it EARLY, not last)
Update `HANDOFF.md`, `PROJECT_STATE.md`, `TASKS.md`, append to `SESSION_LOG.md`, commit, push.

## 6. MAP OF NOTES
HANDOFF (resume here) · JOURNAL (step log) · TASKS · PROJECT_STATE · DECISIONS · ARCHITECTURE ·
PROTOCOL · CODEBASE_MAP · CODING_STANDARDS · TESTING · PLATFORMS · PITFALLS · SESSION_LOG ·
skills/ (procedures) · PROMPTS (for the human)
