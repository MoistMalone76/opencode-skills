# Examples

Real output from applying these skills to the [rfgap](https://github.com/MoistMalone76/rfgap)
project. Trimmed only where noted.

## change-validation

After a UI change (dialog semantics for the profile modal):

```
CHANGE: dialog semantics + focus trap for the profile modal; scanners installed
ACCEPTANCE
  1. modal is role="dialog", aria-modal, labelled by its title  - yes
  2. Tab wraps last -> first, Shift+Tab wraps first -> last      - yes
  3. Shift+Tab from the dialog itself goes to the last control   - yes
  4. Escape closes and focus returns to "Run profile"            - yes
  5. pip-audit clean, bandit clean                               - yes
TESTS: 366 passed (1 new browser test; warnings from bandit removed)
REVIEWED: web/index.html, web/app.js, web/style.css, tools/build_osm_heights.py
TRY IT (1 min): click "Run profile", then press Tab repeatedly - focus
  cycles inside the dialog; press Escape - it closes and the "Run profile"
  button is focused again.
RISK LEFT: aria-modal depends on screen-reader support; the page behind is
  not made inert.
VERDICT: ship
```

## project-review

Quick scan of rfgap, saved to `FOLLOW_UP_IDEAS.md`:

```
PROJECT REVIEW - rfgap - 2026-12-21
365 tests passing | repo staged, not pushed

BLOCKERS            none
HIGH
  1. [ux/ax]   profile modal has no dialog semantics or focus trap
  2. [security] API has no auth - fine on 127.0.0.1, risky if ever exposed
  3. [ux/ax]   coverage bands rely on colour alone (deuteranopia)
MEDIUM
  4. [security] pip-audit / bandit not installed, so this scan could not
               check dependencies or Python static issues
  5. [security] Dependabot / CodeQL not enabled (they need GitHub)
  6. [reporting] report is HTML only
LOW
  - gitleaks / axe-core not available locally

TOP 3 NEXT
  1. modal dialog semantics + focus trap
  2. Dependabot and CodeQL once pushed
  3. install pip-audit and bandit for the next scan
```

The living file it rewrites:

```markdown
# Follow-up ideas for rfgap

## Already done

- Dialog semantics and a focus trap for the profile modal ...

## Still open, ranked by value

1. **Pattern or shape encoding for the coverage bands.** Amber/yellow/green
   are hard to separate with deuteranopia ... `[ux/ax]` (M)
2. **Optional token auth before any non-localhost hosting.** ... `[security]` (M)

The highest value for the least effort is likely 1 and 2.
```

And the chips at the end of the reply:

```
Next: Add modal dialog semantics · Enable Dependabot and CodeQL
Ask for a label (or "do 1") and I'll start; nothing is started yet.
```

## ux-review

Applied to the rfgap UI with live screenshots, grouped by severity:

```
P1  stale coverage stays on screen after inputs change
P1  profile chart x-axis clipped ("4.0 kr")
P1  results land below the fold after a run
P1  text 8.8-10.5 px; .muted contrast 3.8:1 (WCAG AA needs 4.5)
P1  focus ring only a 1 px border change; no prefers-reduced-motion
P2  fixed zoom 11 after coverage; hover-only cell details; gap-only export
P3  always-enabled Run button; no undo for map clicks; blocking panel
```

Each finding came with evidence and a suggested fix, and the top five were
implemented and re-tested.

## github-release

The SOP applied to rfgap produced:

- `docs/` package: INSTALL (with a non-developer path), USAGE, ARCHITECTURE,
  VALIDATION, SCREENSHOTS, release notes, board, publish runbook
- `README`, `LICENSE` (MIT), `THIRD_PARTY_NOTICES`, `CHANGELOG`,
  `CONTRIBUTING`, `SECURITY`, `.github/` (CI, issue templates, PR template)
- git repository with the data excluded, the commit and the push
- public repo, release `v0.1.0`, topics, project board, Dependabot and CodeQL

Result: https://github.com/MoistMalone76/rfgap
