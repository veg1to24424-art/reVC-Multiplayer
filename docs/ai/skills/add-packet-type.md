# Skill: add a network packet type
1. Define the packet struct + ID in the shared protocol header (used by client and server).
2. Add serialize/deserialize (fixed sizes, explicit endianness, bounds-checked reads).
3. Pick the channel: reliable (events) or unreliable (state snapshots).
4. Add the server handler and the client handler.
5. Test with a server + two clients. Log send/recv. Update ARCHITECTURE.md packet list.
