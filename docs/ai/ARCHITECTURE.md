# ARCHITECTURE (target design)

## Components
- Game client: reVC + `src/multiplayer/` (hooks guarded by REVC_MULTIPLAYER)
- Dedicated server: separate headless binary `src/server/`. Relay, entity ownership,
  interest management, scripting. It does NOT run the game simulation.
- Transport: ENet behind a `Transport` interface (swappable later).
- Server scripting: Lua 5.4 embedded in the server (events, natives, resources).
- UI: RmlUi (HTML/CSS-style) on the client, driven by Lua. Optional CEF/WebView later.

## Netcode model
- UDP, ~20-30 Hz snapshots, delta-compressed. Reliable channel only for events/spawns/chat.
- Entity ownership: nearest player simulates an NPC/vehicle; others interpolate.
  Ownership migrates when the owner leaves or moves away.
- Clients render remote entities ~100 ms in the past, blending snapshots.
  Extrapolate briefly on late packets. Correct errors by smoothing, never snapping.
- Server validates critical things (damage, spawns) and relays the rest.

## Resource layout (server dev facing)
resources/<name>/resource.toml, server.lua, client.lua, ui/*.rml|html|css

## Folder map
(AI: fill in as folders are created)
