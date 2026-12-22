# opencode-skills v0.1.0

First tagged release: eight OpenCode skills and three slash commands for
planning, debugging, testing, UI review, validation, project review,
shipping and handoff - plus a remote catalog and an automated consistency
check.

## Highlights

- **Skills:** `spec`, `debugging`, `test-authoring`, `ux-review`,
  `change-validation`, `project-review`, `github-release`, `handoff`.
- **Commands:** `/review`, `/ship`, `/ux`.
- **Remote catalog:** `index.json` works as an HTTP catalog for the
  `skills` config array.
- **CI:** `tools/check-consistency.ps1` runs on every push and verifies
  copies, catalog and docs agree.

## Install

```powershell
git clone https://github.com/MoistMalone76/opencode-skills.git
Copy-Item -Recurse opencode-skills\spec, opencode-skills\debugging, `
    opencode-skills\test-authoring, opencode-skills\ux-review, `
    opencode-skills\change-validation, opencode-skills\project-review, `
    opencode-skills\github-release, opencode-skills\handoff `
    "$HOME\.config\opencode\skills\"
Copy-Item opencode-skills\commands\*.md "$HOME\.config\opencode\commands\"
```

Or as a catalog:

```jsonc
// ~/.config/opencode/opencode.json
{ "skills": ["https://raw.githubusercontent.com/MoistMalone76/opencode-skills/main/"] }
```

See [docs/INSTALL.md](https://github.com/MoistMalone76/opencode-skills/blob/main/docs/INSTALL.md)
for update and removal steps.

## Known limits

- Skills are guidance, not enforcement: the agent still decides to follow
  them.
- A/B tests showed these skills standardize output more than they raise
  ceiling quality on easy tasks.
- Open items are tracked in
  [FOLLOW_UP_IDEAS.md](https://github.com/MoistMalone76/opencode-skills/blob/main/FOLLOW_UP_IDEAS.md).

## Links

- [Changelog](https://github.com/MoistMalone76/opencode-skills/blob/main/CHANGELOG.md)
- [README](https://github.com/MoistMalone76/opencode-skills#readme)
