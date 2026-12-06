# PROMPTS (for the HUMAN — copy & paste into any AI tool)

## Start / resume (use this EVERY new session)
Read AGENTS.md and follow it exactly. Resume from docs/ai/HANDOFF.md. Journal every step with tools/checkpoint.

## After a session died / hit a limit
Read AGENTS.md. The last session was cut off. Follow docs/ai/skills/recover-from-crash.md, then continue.

## If the AI forgot to save notes
Stop. Update docs/ai/HANDOFF.md, PROJECT_STATE.md, TASKS.md and SESSION_LOG.md right now, then commit and push.

## If the AI is going off track / making a mess
Stop. Re-read AGENTS.md rules. Revert to the last good commit for the files you changed, journal why, and redo the task in smaller steps.

## For a weak/small model
Do ONLY the single task named in docs/ai/TASKS.md "Current task". Do not touch anything else. Journal before and after each step.

## Ask the AI to review its own work
Review the last 5 commits against AGENTS.md rules and docs/ai/CODING_STANDARDS.md. List violations. Fix them one at a time.

## Switching tool (OpenCode <-> Cline)
Nothing to do. Both read AGENTS.md. Just paste the "Start / resume" prompt.
