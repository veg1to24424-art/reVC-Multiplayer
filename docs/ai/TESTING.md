# TESTING
- Primary test: server + 2 clients on one PC (see skills/test-two-clients.md).
- Smoothness checks: walk/drive in circles; watch for snapping, jitter, teleporting.
- Bad network: simulate 100 ms latency + 5% loss if possible; entities must stay smooth.
- Regression: single-player (without multiplayer) must still launch and play.
- Record every result as PASS / FAIL / UNTESTED in PROJECT_STATE.md. Never write PASS unless run.

## How the human tests (no local compiling)
1. Push branch -> CI builds -> green.
2. Download the artifact (GitHub: Actions -> the run -> Artifacts), unzip.
3. Copy the built .exe/files into the human's own Vice City game folder (game data is NEVER in the repo) and run.
4. For multiplayer: run the server binary + 1-2 clients.
