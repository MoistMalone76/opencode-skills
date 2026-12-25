---
name: Suggest Next
description: End a finished task with 2-4 next-step options through the `question` tool - the OpenCode stand-in for Freebuff's follow-up suggestion chips. Use after completing a task, before ending the turn.
---

# Suggest Next

Report the result first. Then offer the user 2-4 next steps.
OpenCode has no suggestion chips, so use the `question` tool.

## Rules

- Write the full answer or result as plain text first. Never put the answer in
  the question.
- Call the `question` tool as the last thing in the turn. No tool call after it.
- One question: header `Next step`, short question text (`What next?`),
  `multiple` off.
- 2-4 options. Put the recommended one first and add `(Recommended)` to its
  label. If the task is fully closed and only one honest option exists, offer
  that one; never pad.
- `label`: 2-4 words, imperative (`Add tests`).
- `description`: one short line on what the option will do.
- Do not add an `Other` option. The tool gives the user a free-text field.

## What counts as a good option

- Alternatives: `Cache the data in local storage instead`.
- Related features: `Show the state data in a hover card`.
- Cleanup: `Split app.ts into focused modules`.
- Tests: `Add unit tests for this change`.
- Checks you can run yourself: `Check the login flow in the browser and fix
  what breaks`.
- `Continue with the next step` - when a plan has more steps.

Name the outcome, not the steps. Leave out file paths, function names and
ordering unless one of them is the point. The option must still stand on its
own.

## Never suggest

- `Commit these changes` (unless the user asked).
- Chores for the user: `Ask your designer...`, `Check with your manager...`.
  Work you can do is a goal; work only the user can do is a chore.
- An option you already offered earlier in this task, unless nothing else fits.

## Notes

- The `question` tool is real. Never write `<question ... />` or any pseudo
  tool markup as text.
- If the tool cannot be called here, ask in plain prose with numbered options.
- Do not stop for suggestions when the user asked for continuous or
  autonomous work. Keep going until the goal is met or you need input.
