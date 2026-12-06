# Skill: recover after a previous session was cut off
1. `git status` and `git diff --stat` — is there uncommitted work? Commit it first:
   `tools/checkpoint "RECOVER: saved leftover uncommitted work from cut-off session"`.
2. Read the last 40 lines of JOURNAL.md. Find the last `STARTED:` without a matching `DONE:`.
   That step is INCOMPLETE. Its files may be half-written.
3. Look at `git log -5 -p --stat` for the files that step touched.
4. Try to build. If the build fails, the half-done step is the likely cause. Finish it or
   revert only that step's changes (`git checkout <commit> -- <file>`), and journal what you did.
5. Do NOT assume the notes are fully true. Verify against the code and a build.
6. Journal `DONE: recovered, state is ...` then rewrite HANDOFF.md.
