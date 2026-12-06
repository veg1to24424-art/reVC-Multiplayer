# DECISIONS (do not re-debate; add new ones at the bottom)

D1: Transport = ENet behind a Transport interface. Reason: tiny, UDP reliable+unreliable,
    builds on Windows/Linux/Android. GameNetworkingSockets rejected (hard on Android).
D2: Server = standalone headless binary, no game sim. Reason: reVC logic is coupled to rendering.
D3: Server scripting = Lua 5.4. Reason: embeddable, fast, small, portable. TypeScript may be added later.
D4: UI = RmlUi. Reason: HTML/CSS-like, OpenGL, works on all platforms incl. Android. CEF is desktop-only/heavy.
D5: NPC/vehicle sync via entity ownership + interpolation (OneSync-style), not lockstep.
D6: Multiplayer code isolated in its own folders with #ifdef REVC_MULTIPLAYER hooks.

D7: Builds run on GitHub Actions, not on the dev PC (too weak). Human downloads the build artifact and
    copies the .exe into their own Vice City game folder to test. AI reads CI logs with the `gh` CLI.
