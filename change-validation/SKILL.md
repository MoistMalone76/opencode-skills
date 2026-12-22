---
name: Change Validation
description: Validate a unit of work before reporting back - restate the task and acceptance criteria, run the right tests, self-review the change, and hand the user a 2-minute manual check with a ship/needs-work verdict. Use after finishing a feature, bugfix, refactor or UI change.
---

# Change Validation

Run this after each unit of work, before saying "done". Scale it by risk -
never skip the report, only its depth.

## Tiers

| Tier | When | What runs |
|---|---|---|
| **Quick** | docs, comments, pure styling | the tests that touch it, one-line report |
| **Standard** | feature, bugfix, refactor, UI change | full suite, a targeted end-to-end check, self-review, try-it script |
| **Deep** | engine model, API contract, data format, security-relevant change | Standard + fresh-clone run (no local data) + live API/CLI/browser E2E + update docs/VALIDATION |

## Phase 1 - Plan (before coding; required for Standard and Deep)

Post 3-6 lines and keep them in the final report:

```
INTENT: <the request in one sentence>
ACCEPTANCE: 1. ...  2. ...        (user-visible, testable)
RISKS: <what could break, edge cases>
TESTS: <what will be run>
```

For non-trivial or high-risk work, wait for the user to confirm this before
implementing. When the skill fires mid-task or the user is not responding,
post the plan and continue.

## Phase 2 - Test

- Run the project's full suite (e.g. `python -m unittest discover -s tests`).
- Exercise the actual path end to end: call the API, run the CLI, drive the
  browser flow - unit tests alone do not prove the feature works.
- Deep tier: repeat with no local data directory and no cached assets;
  data-dependent tests must **skip**, never fail.
- Record real numbers. Never write "tests pass" without the count.

## Phase 3 - Self-review

Read the diff as a reviewer would:

- Correctness and edge cases: empty, zero, negative, NaN, huge, concurrent,
  stale input.
- Errors name the field, the value and the fix; no silent fallbacks.
- Resources closed; no unbounded loops or allocations.
- Security: input bounds, validation, injection, secrets, file access.
- Performance on the hot path.
- Docs, units and provenance updated.
- UI changes: also run the `ux-review` skill - labels, focus, contrast,
  colour-independence, reduced motion, empty/loading/error/stale states.

Fix what you find; mention it in the report.

## Phase 4 - Report

```
CHANGE: <what changed>
ACCEPTANCE
  1. <criterion> - yes/no (evidence)
TESTS: <n passed, n failed, n skipped (why)>
REVIEWED: <n files>; fixed <what the review caught>
TRY IT (2 min): <exact clicks/commands and what to expect>
RISK LEFT: <what is not covered>
VERDICT: ship | needs work
```

Rules: never claim a test you did not run; say why something was skipped;
keep the try-it steps copy-pasteable; end with the verdict, not a wall of
detail.
