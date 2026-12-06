# TASKS

## Current task
T1: Get a GREEN GitHub Actions build of the unmodified project (Windows first, then Linux).
    - Check if `.github/workflows/` already exists in the repo (reVC/re3 usually have CI). If so, adapt it.
    - Otherwise create `.github/workflows/build.yml` using the build system the repo actually uses
      (premake5 / CMake — read README to find out). Checkout with `submodules: recursive`.
    - Upload the built binaries as workflow artifacts (NO game assets).
    - Trigger on push to any branch + manual run (`workflow_dispatch`).
    - Use `gh run watch` / `gh run view --log-failed` to read errors and fix them. See the skill.
    - Record exact steps in docs/ai/PLATFORMS.md. Do NOT write multiplayer code yet.

## Next (in order, one at a time)
T2: List the platforms the repo supports (PLATFORMS.md); add CI jobs for each platform that's feasible.
T3: Add `src/multiplayer/` + `src/server/` skeleton, guarded by REVC_MULTIPLAYER, CI green on all platforms.
T4: Add ENet behind a `Transport` interface. Headless server binary accepts connections.
T5: Client connects, join/leave, chat message, 20-30 Hz tick.
T6: Remote player: position/rotation/animation sync with interpolation.
T7: Vehicle sync with ownership.
T8: Ped/NPC sync with ownership + migration.
T9: Embed Lua 5.4 on the server: events, resources (resource.toml).
T10: RmlUi in-game UI + Lua bridge.
T11: Android build, regression check of single-player.

Rule: do not start T8+ until T6 feels smooth with 2 clients.

## Blocked / questions for the human
- (none)

## Done
- (none)
