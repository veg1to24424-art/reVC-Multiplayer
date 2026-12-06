# Contributing to reVC Multiplayer

Thanks for helping. This project is early-stage, so the most valuable contributions are focused, well-tested and easy to review.

## Ground rules

1. **Never commit game assets** (models, textures, audio, `.img`, `.dat` and so on). Code and our own docs only.
2. **Keep every platform building.** No platform-specific APIs in shared code without an `#ifdef` or a platform layer.
3. **Single-player must keep working.** Multiplayer hooks in original game files are minimal and guarded with `#ifdef REVC_MULTIPLAYER`.
4. **Do not modify submodules** (`librw`, `ogg`, `opus`, `opusfile`).
5. **No new dependency without justification** recorded in [`docs/ai/DECISIONS.md`](docs/ai/DECISIONS.md).

## Workflow

- Pick a task from [`docs/ai/TASKS.md`](docs/ai/TASKS.md) (or open an issue to discuss first).
- Branch per task: `feat/<short-name>`, `fix/<short-name>`. Do not commit straight to `miami`.
- Keep changes small. One logical change per pull request.
- Builds run on GitHub Actions; a PR should have a green build before review.
- Network protocol changes must update [`docs/ai/PROTOCOL.md`](docs/ai/PROTOCOL.md) and bump the protocol version.

## Code style

See [`docs/ai/CODING_STANDARDS.md`](docs/ai/CODING_STANDARDS.md). In short: match the surrounding style, explicit serialization for anything on the wire, bounds-check all incoming data, comment *why* not *what*.

## Testing

See [`docs/ai/TESTING.md`](docs/ai/TESTING.md). Smoothness matters here: check for snapping, jitter and teleporting with at least two clients, and confirm single-player still launches.

## AI agents

If you contribute using an AI agent, point it at [`AGENTS.md`](AGENTS.md). It contains the rules and the session procedure.