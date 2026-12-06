# CODING STANDARDS
- Match the existing reVC code style in files you edit. New multiplayer files: consistent, small functions.
- Network structs: fixed-size types (uint8_t/int32_t/float), explicit serialization, never memcpy raw structs
  across the wire. Bounds-check every read. Treat all incoming data as hostile.
- No dynamic allocation in per-tick hot paths where avoidable.
- Every packet has a version/ID in docs/ai/PROTOCOL.md. Bump protocol version on any change.
- Comments explain WHY. Keep functions short. One job per file.
- No new global state in original game files; hold state in our own multiplayer module.
- Build must pass on every platform you can build before you mark a task DONE.
