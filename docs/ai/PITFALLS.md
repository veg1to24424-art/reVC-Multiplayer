# PITFALLS (what NOT to do / traps found. AI: append one line per lesson. Newest at bottom.)
- Do not run every NPC on every client; use entity ownership (see DECISIONS D5).
- Do not snap remote entities to the received position; blend/interpolate.
- Do not use blocking network calls on the game's main loop.
- Do not send full state every tick; send deltas.
- Do not trust the client for damage/spawns without server validation.
- Do not put platform-specific code in shared files without #ifdef / a platform layer.
- Do not commit game assets or build output (`build/`, `bin/`, `*.obj`, `*.o`).
