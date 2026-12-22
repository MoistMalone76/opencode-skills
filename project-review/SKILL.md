---
name: Project Review
description: Review the whole project's progress and propose what to do next, covering security, bugs, UX/accessibility, code health and release readiness. Produces a prioritized report, a ranked FOLLOW_UP_IDEAS.md and 2-3 next-action chips. Use on request, at a milestone, or before a GitHub release.
---

# Project Review

Read-only: this skill never fixes code. It finds, ranks and proposes; each
approved idea then goes through the `change-validation` skill.

## When

On request (the `/review` command), at a milestone, or before the
`github-release` pre-flight.

## Inputs

The project's plan/roadmap, README and docs, the current test suite, recent
changes, and the board or issue list if one exists.

## Checks - tag every finding

- `[progress]` - done vs planned, stale docs or claims, forgotten limits,
  test-count drift, open items that quietly disappeared.
- `[bugs]` - suite failures or unexplained skips, untested error paths,
  flaky tests, TODO/FIXME markers, recent changes nobody verified.
- `[security]` - dependency audit (`pip-audit`, `npm audit` when installed),
  secret scan (`gitleaks` when installed), static checks (`bandit` for
  Python), input bounds, auth/exposure, unsafe HTML/eval, file access,
  third-party data handling. On a deep audit, read `references/security.md`
  and walk its checklist.
- `[ux/ax]` - load the `ux-review` skill; automated checks (axe-core, pa11y,
  Lighthouse contrast) when available; keyboard paths, labels, colour-only
  meaning, small type, empty/error/stale states.
- `[health]` - dead code, duplication, unbounded inputs, leaks, hot paths.
- `[release]` - what would block a `github-release` right now.

## Tiers

- **Quick scan**: suite + stale docs + obvious risks + top 3.
- **Deep audit**: everything above, with dependency/secret/static scans,
  an accessibility pass with screenshots, and a per-module read.

## Report

```
PROJECT REVIEW - <project> - <date>
<n> tests passing (<n> skipped) | <repo state>

BLOCKERS
  none
HIGH
  1. [security] <title>
     evidence: <file:line, test, screenshot>
     plan: <small steps> (S/M/L)
MEDIUM
  ...
LOW
  ...

TOP 3 NEXT
  1. ...
SAVED: FOLLOW_UP_IDEAS.md
```

Severity honestly: a blocker blocks use or release; HIGH is real risk or a
clear user-facing defect; MEDIUM is friction; LOW is polish. Every item needs
evidence - never invent findings, and say which tools were missing. For
anything that happened before, propose the deterministic check that prevents
it (lint rule, test, CI gate) - a note is the weakest fix.

## FOLLOW_UP_IDEAS.md (living document at the repo root)

Rewrite it each review; move finished ideas into "Already done" and never
re-suggest them:

```
# Follow-up ideas for <project>

## Already done

- <finished item>
- ...

## Still open, ranked by value

1. **<Title.>** <one-sentence rationale> `[area]` (S) <evidence>
2. ...

The highest value for the least effort is likely 1, 2 and 3.
```

## End with 2-3 chips

Take the top of the ranking and offer short imperative labels (OpenCode has
no chip buttons, so make them selectable text) plus the ready prompt:

```
Next: Implement data age warning · Add delta view
Ask for a label (or "do 1") and I'll start; nothing is started yet.
```
