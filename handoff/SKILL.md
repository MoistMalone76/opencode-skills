---
name: Handoff
description: Write a HANDOFF.md at the end of a session so the next one resumes without re-reading the chat - current state, the exact next step, decisions, dead ends and commands. Use when ending a session, switching machines, or handing work to another agent or person.
---

# Handoff

Write for the next session, not for the record: it should be able to
continue in under a minute.

## When

- End of a session, before a context switch or when context is getting long.
- Handing work to another agent, machine or person.
- Not a substitute for commits: commit real work first, then hand off.

## Process

1. Check the tree (`git status`) - never hide uncommitted work in a handoff.
2. Write or update `HANDOFF.md` at the project root with the template below.
3. Replace stale sections instead of appending; mark finished items done.
4. Point, do not paste: reference paths, functions and commands instead of
   copying code or chat.

## Template

```
# Handoff - <project> - <date>

## State
- Done: ...
- In flight: <what remains and where exactly it stops>
- Not started: ...

## Next step
1. <the exact next action, small enough to start immediately>
   verify with: <command>

## Decisions
- <decision> - why, and what was rejected

## Dead ends
- <what was tried and failed> - do not retry it

## Open questions
- ...

## Commands
- run: <...>
- test: <...>
```

## Rules

- The next step must be actionable without reading the chat: file, function,
  command.
- Record failed attempts; a handoff that hides dead ends causes repeats.
- Include the last command result, not just the command.
- No secrets, tokens or personal data - it may be committed.
- If the project keeps `FOLLOW_UP_IDEAS.md`, move surviving ideas there and
  link it instead of duplicating them.
- Keep it 30-60 lines. A handoff nobody reads is a diary.
