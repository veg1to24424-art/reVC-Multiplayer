# ROADMAP — reVC Multiplayer (full plan to a professional, cross-platform multiplayer)

HOW TO USE (AI): This is the big picture. `TASKS.md` holds the small tasks. When you START a phase,
break it into small tasks (each ~10-30 minutes, one clear "done when") and write them into TASKS.md.
Do phases in order. Never start a phase before the previous phase's "Done when" is met and recorded
in PROJECT_STATE.md. Do not claim a phase is done without a green CI build AND a test result.

Quality bar (applies to every phase): no rubber banding/snapping, single-player still works,
every supported platform still builds, protocol changes documented in PROTOCOL.md.

---
## PHASE 0 — Foundation
- Green GitHub Actions build of the unmodified game (Windows, then Linux; others as feasible)
- Inventory of platforms the repo supports -> PLATFORMS.md; CODEBASE_MAP.md first pass
  (main loop, player/ped/vehicle classes + pools, script engine, input, rendering, platform layers)
- `REVC_MULTIPLAYER` build flag; `src/multiplayer/` and `src/server/` skeletons; headless server target
- Logging, config-file loading, version/protocol constants
**Done when:** CI green on all feasible platforms with the skeleton merged; single-player unchanged.

## PHASE 1 — Connection & core netcode
- ENet behind `Transport` interface; server accepts clients; handshake with protocol version check
- Join/leave/timeout handling; chat; server tick (20-30 Hz); client clock sync; ping/loss stats
- Network debug overlay (ping, loss, snapshot rate) and a "simulate latency/loss" test switch
**Done when:** 2 clients join a server, chat, leave cleanly, survive 100 ms + 5% loss without crashing.

## PHASE 2 — Player sync (first thing you can SEE)
- Remote player peds spawn/despawn; send position/rotation/velocity/animation/weapon/health
- Snapshot interpolation buffer (render ~100 ms in the past); extrapolate briefly; smooth corrections
- Local player: no input lag (no waiting on the server)
**Done when:** two players run, jump, swim, climb around each other with no snapping at 100 ms/5% loss.

## PHASE 3 — Vehicles
- Vehicle spawn/despawn sync; enter/exit (driver + passengers); driving state sync
- Ownership: driver simulates; others interpolate; smooth handoff on enter/exit
- Damage, horn/lights, doors, visual state
**Done when:** players drive, crash and ride together smoothly; nobody sees cars teleport.

## PHASE 4 — Shared world & NPCs (the hard part)
- Entity ownership system + migration (owner leaves/moves away)
- Interest management / streaming radius (only sync what's near)
- Peds and traffic sync; pickups; time of day and weather sync
- Decide how to handle the original mission/main script (disable or sandbox single-player scripts in MP)
**Done when:** 4+ players see the same pedestrians and traffic behaving the same; ownership handoff is invisible.

## PHASE 5 — Combat
- Weapons, shooting, melee; damage/death/respawn; server validates damage
- Basic lag compensation for hit registration
**Done when:** a deathmatch between 4 players feels fair and consistent at 100 ms.

## PHASE 6 — Server scripting (Lua)
- Embed Lua 5.4 in the server (sandboxed: no OS/file/network escapes)
- Resource system: `resource.toml`, server/client scripts, start/stop/restart resources, hot reload
- Events (server<->client), commands, timers, player/vehicle/ped API, permissions, error reporting
- Written API docs + example resources
**Done when:** a new dev writes a working "hello" and "teleport command" resource from the docs alone.

## PHASE 7 — Client UI & content delivery
- RmlUi (HTML/CSS-style) in-game UI, cursor/input focus handling, Lua <-> UI bridge
- Server sends client scripts/UI files to joining clients (cached, hash-checked)
- Built-ins: chat, scoreboard, notifications, menu examples
**Done when:** a resource ships a HUD + clickable menu in HTML/CSS that talks to server Lua.

## PHASE 8 — Server infrastructure
- Server config, player limits, whitelist/bans/admin permissions, console/RCON
- Persistence API (SQLite), player identity/auth, structured logs
- Server browser + master server, NAT/port documentation, Docker image for hosting
**Done when:** someone can host a public server from a clean machine using the docs.

## PHASE 9 — Security & hardening
- Server never trusts the client (validate movement, damage, spawns); rate limiting; packet bounds checks
- Fuzz-test packet parsers; protocol versioning; basic cheat detection hooks
**Done when:** malformed/hostile packets cannot crash or desync the server (fuzz tests pass).

## PHASE 10 — Cross-platform completion
- Linux client + server, Android client (touch controls, UI scaling), others the repo supports
- CI matrix builds all of them; performance pass for low-end hardware
**Done when:** each supported platform joins the same server and plays smoothly together.

## PHASE 11 — Release
- Launcher/installer and update flow, crash reporting, versioned releases, license decision
- Example gamemodes (freeroam, deathmatch, race), project website/docs, load test (32/64/100 players)
**Done when:** a stranger can download, install, join a server and play without help.

---
## Known risks (read before starting those phases)
- Phase 4 is research-heavy: reVC's game logic is not deterministic or designed for networking.
- The original mission script engine may fight multiplayer; decide early (Phase 4) how to disable it.
- Android is the biggest unknown (input, UI, build); check feasibility in Phase 0 and again in Phase 10.
- Optional later: voice chat, anti-cheat beyond basics, custom asset streaming, mod tools.
