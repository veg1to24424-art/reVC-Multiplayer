# reVC Multiplayer

**A native, cross-platform multiplayer for Grand Theft Auto: Vice City, built on the open-source [reVC](https://github.com/mrxenginner/reVC) reimplementation.**

Smooth synced players, vehicles and NPCs. A modern server scripting language. Real UI for server developers. Inspired by what FiveM does for GTA V, built for Vice City.

> **Status: pre-alpha, early development.** The multiplayer layer is being designed and built from scratch. Nothing below marked *Planned* exists yet. This README only claims what is actually working (see [Project status](#project-status)).

---

## Goals

| Goal | What it means |
|---|---|
| **Smooth sync** | No rubber banding. Remote players, vehicles and NPCs are interpolated, not snapped. |
| **Synced NPCs** | The world is shared. Peds and traffic behave the same for everyone via entity ownership. |
| **Cross-platform** | Every platform reVC supports: client and server builds for Windows, Linux, Android and more. |
| **Modern server scripting** | A clean, fast scripting language (Lua) with an event-driven API. No ancient Squirrel/Pawn workflows. |
| **Real UI** | Server developers build menus, HUDs and dialogs with HTML/CSS-style markup, not by hand-placing buttons in code. |
| **Open and hackable** | Clear architecture, documented protocol, friendly to contributors. |

## How it will work

```
 ┌──────────┐        UDP (ENet)         ┌───────────────────────┐
 │  Client  │ <-----------------------> │   Dedicated server    │
 │ reVC +   │   snapshots (unreliable)  │  relay, ownership,    │
 │ net layer│   events (reliable)       │  interest mgmt, Lua   │
 └──────────┘                           └───────────────────────┘
```

- **Entity ownership:** the player nearest to an NPC or vehicle simulates it; everyone else interpolates. Ownership migrates when players move away or leave.
- **Snapshots, not lockstep:** about 20-30 Hz delta-compressed state over UDP. Reliable channel only for events, spawns and chat.
- **Interpolation:** remote entities render slightly in the past and blend between snapshots. Errors are smoothed, never snapped.
- **Dedicated server:** a standalone headless binary (it does not run the game simulation). It runs your Lua resources.

Full details: [`docs/ai/ARCHITECTURE.md`](docs/ai/ARCHITECTURE.md) and [`docs/ai/DECISIONS.md`](docs/ai/DECISIONS.md).

## Server scripting (design sketch, *Planned*)

Servers are made of **resources**, folders with a manifest, scripts and UI. This is the intended shape; names may change.

`resources/hello/resource.toml`
```toml
name = "hello"
version = "0.1.0"
server_scripts = ["server.lua"]
client_scripts = ["client.lua"]
ui = "ui/index.html"
```

`resources/hello/server.lua`
```lua
on("player:join", function(player)
  player:notify("Welcome to the server, " .. player.name .. "!")
end)

on("ui:buy", function(player, item)
  -- events from the HTML UI arrive here
  player:giveWeapon(item.weapon, 100)
end)
```

`resources/hello/ui/index.html`
```html
<button onclick="send('buy', { weapon: 'uzi' })">Buy Uzi</button>
```

## Project status

| Area | State |
|---|---|
| Base game builds (CI) | Not yet verified |
| Networking core (ENet, connect/chat) | Planned |
| Player sync | Planned |
| Vehicle sync | Planned |
| NPC sync + ownership | Planned |
| Lua server scripting | Planned |
| In-game UI (RmlUi) | Planned |
| Linux / Android builds | Planned |

The live roadmap is in [`docs/ai/TASKS.md`](docs/ai/TASKS.md) and the current state in [`docs/ai/PROJECT_STATE.md`](docs/ai/PROJECT_STATE.md).

## Requirements

- **A legally obtained copy of GTA: Vice City.** This project contains **no** game assets and never will. You supply your own game files.
- A supported platform (see [`docs/ai/PLATFORMS.md`](docs/ai/PLATFORMS.md)).

## Building

Build instructions for the underlying game are in the upstream README, preserved at [`docs/UPSTREAM_README.md`](docs/UPSTREAM_README.md). Because this is a large C++ project, builds for this repository run on **GitHub Actions**: push a branch, then download the artifacts from the Actions tab. Platform-specific, verified build steps are tracked in [`docs/ai/PLATFORMS.md`](docs/ai/PLATFORMS.md).

When cloning, fetch submodules:
```
git clone --recursive https://github.com/veg1to24424-art/reVC-Multiplayer
```

## Repository layout

```
src/                 original reVC source (modified only by small, guarded hooks)
src/multiplayer/     client networking and sync          (planned)
src/server/          dedicated server + Lua runtime       (planned)
resources/           example server resources             (planned)
docs/                documentation and project notes
tools/               helper scripts
```

Multiplayer hooks into original game code are guarded with `REVC_MULTIPLAYER`, so single-player keeps working.

## Contributing

Contributions are welcome. Please read [`CONTRIBUTING.md`](CONTRIBUTING.md) first. In short: small focused changes, one branch per task, never commit game assets, keep every platform building.

## AI-assisted development

Much of this project is developed with AI coding agents. To keep work consistent across sessions and tools, the repository includes agent instructions ([`AGENTS.md`](AGENTS.md)) and shared project notes in [`docs/ai/`](docs/ai/). Human contributors can use the same notes as the most current map of what is done and what is next.

## Legal and credits

- This project is **not affiliated with, endorsed by, or connected to Rockstar Games or Take-Two Interactive.** *Grand Theft Auto* and *Vice City* are trademarks of Take-Two Interactive.
- It is built on **reVC**, a reverse-engineered reimplementation of Vice City, which builds on the **re3** project, **librw** and other open-source work. Their authors and contributors deserve the credit for the foundation. See [`docs/UPSTREAM_README.md`](docs/UPSTREAM_README.md) for upstream credits and licensing.
- Licensing of the multiplayer additions: to be decided (see [`LICENSE`](LICENSE) when present). Until then, the upstream terms apply to upstream code.