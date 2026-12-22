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
- `spec` clarified after an A/B (template is a floor; [needs answer] still
  applies when the user cannot answer).
- `ux-review` trimmed after an A/B showed the baseline matched it on 10/10
  seeded defects.

## Still open, ranked by value

1. **Single source for install commands.** Duplicated in README (PowerShell
   + sh) and INSTALL (PowerShell + sh) - every new skill needs 4 edits.
   `[health]` (M)
2. **Cut a v0.1.0 release and tag.** Catalog users pull `main` directly, so
   there is no rollback point today. `[release]` (S)

The highest value for the least effort is likely 2.
