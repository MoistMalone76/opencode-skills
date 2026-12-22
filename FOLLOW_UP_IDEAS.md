# Follow-up ideas for opencode-skills

## Already done

- Eight skills and three commands shipped: spec, debugging, test-authoring,
  handoff, ux-review, change-validation, project-review, github-release;
  /review, /ship, /ux.
- `references/security.md` in project-review - deep security checklist.
- Consistency check script + CI (`tools/check-consistency.ps1`,
  `.github/workflows/check.yml`).
- `docs/EXAMPLES.md` refreshed - every skill now has an example.
- `docs/banner.svg` refreshed - all eight skills.
- `v0.1.0` released and tagged.
- Install commands now live only in `docs/INSTALL.md`; README links to it.
- Install/sync scripts (`tools/install.ps1`, `tools/install.sh`) - copy or
  update everything, with drift detection.
- `perf`, `data-quality` and `ab-test` skills.
- `spec` clarified after an A/B (template is a floor; [needs answer] still
  applies when the user cannot answer).
- `ux-review` trimmed after an A/B showed the baseline matched it on 10/10
  seeded defects.

## Still open, ranked by value

Nothing open. New ideas go here first, and only get built if an A/B shows
they add something the baseline does not already do.
