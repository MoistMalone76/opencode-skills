---
name: UX Review
description: Review or design a user interface with a workflow checklist and accessibility baseline (WCAG 2.2 AA). Use for UI/UX changes, new screens, usability feedback, or interface polish in any project.
---

# UX Review

Apply these when designing or reviewing any interface: web app, desktop
tool, dashboard, map, or CLI output.

## House rules

- The user's goal, not the widget, is the unit of design. Name the task
  before styling anything.
- Every number shown carries its unit and its provenance (measured,
  modelled, planning-grade).
- Prefer preventing an error to explaining it, and explaining it to
  silently correcting it.
- Acknowledge input in under ~400 ms; anything longer needs a progress
  indicator and a cancel path.
- Never discard what the user typed because a request failed.
- Fewer simultaneous choices; put advanced options behind progressive
  disclosure.
- Primary actions large and close; small or destructive targets
  separated from them.
- One highlighted element per view; status colours always mean the same
  thing.
- Permissive input, strict output: accept sloppy coordinates, normalise
  them, never emit them.

## Review workflow

Run the automated checks you have (`@axe-core/cli`, `pa11y`, Lighthouse
contrast) first and report their output before any manual finding; name the
tools that were missing.

1. **Task walk**: name the top 3 user tasks, click through each, note
   friction.
2. **States pass**: for every view - empty, loading, partial, stale,
   error, success, disabled.
3. **Data pass**: units, rounding, provenance, sortable/filterable
   tables, export for anything worth keeping.
4. **Error pass**: force a validation error, a 500 and an offline state;
   check message, field highlight, retained input and recovery.
5. **Accessibility pass**: keyboard only, tab order, focus visibility,
   labels, contrast, screen-reader semantics.
6. **Density pass**: can the user answer "where, what, how good, why"
   from one screen?

## Accessibility baseline (WCAG 2.2 AA)

- Text contrast 4.5:1 (3:1 for large text); non-text UI components 3:1.
- Visible focus, full keyboard paths, labelled controls, `aria-live`
  status regions.
- Never encode meaning in colour alone; add shape, pattern, outline or
  text.
- Respect `prefers-reduced-motion`; animation must be pausable.
- Touch targets >= 24 px; 44 px recommended. Zoom allowed, no timing
  traps.

## Fast checklist

- [ ] One primary action per view, obvious.
- [ ] Every input labelled; every number has a unit.
- [ ] Long operations show progress and can be cancelled.
- [ ] Old results cleared or marked stale when inputs change.
- [ ] Errors name field + value + fix, shown next to the field.
- [ ] Empty / loading / error states designed, not default.
- [ ] Colour-blind safe; contrast >= 4.5:1; focus ring visible.
- [ ] Works at 320 px width and by keyboard.
- [ ] No information available only on hover.
- [ ] Exports for results the user may need to keep.

## Tooling

- `@axe-core/cli`, `pa11y` or Lighthouse for automated accessibility and
  contrast checks.
- Playwright (or a CDP harness) screenshots for visual regression; prefer
  behaviour assertions over pixel assertions.
- ColorBrewer or Viridis palettes for map/data colours; verify with a
  contrast checker.
