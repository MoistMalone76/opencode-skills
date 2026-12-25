# Install

Skills are plain folders containing `SKILL.md`. OpenCode searches, from
lowest to highest precedence:

| Scope | Location |
|---|---|
| Global | `~/.config/opencode/skills` |
| Global compatibility | `~/.claude/skills`, `~/.agents/skills` |
| Project | `.opencode/skills` (from the working directory up to the root) |
| Project compatibility | `.claude/skills`, `.agents/skills` |
| Configured | any directory in the `skills` array of `opencode.json(c)` |

On Windows, `~/.config/opencode` is `C:\Users\<you>\.config\opencode`.

## Script (recommended)

Windows PowerShell:

```powershell
git clone https://github.com/MoistMalone76/opencode-skills.git
.\opencode-skills\tools\install.ps1            # first install
.\opencode-skills\tools\install.ps1 -Update    # after git pull
```

macOS / Linux:

```sh
git clone https://github.com/MoistMalone76/opencode-skills.git
sh opencode-skills/tools/install.sh            # first install
sh opencode-skills/tools/install.sh --update   # after git pull
```

Files that differ from the repository are left alone unless you pass
`-Update` / `--update`; `-WhatIf` previews what would happen.

## Copy the folders (manual)

Windows PowerShell:

```powershell
git clone https://github.com/MoistMalone76/opencode-skills.git
Copy-Item -Recurse opencode-skills\spec, opencode-skills\debugging, `
    opencode-skills\test-authoring, opencode-skills\perf, `
    opencode-skills\data-quality, opencode-skills\ab-test, `
    opencode-skills\ux-review, opencode-skills\change-validation, `
    opencode-skills\project-review, opencode-skills\github-release, `
    opencode-skills\handoff, opencode-skills\promo, `
    opencode-skills\suggest-next `
    "$HOME\.config\opencode\skills\"
Copy-Item opencode-skills\commands\*.md "$HOME\.config\opencode\commands\"
```

macOS / Linux:

```sh
git clone https://github.com/MoistMalone76/opencode-skills.git
cp -r opencode-skills/{spec,debugging,test-authoring,perf,data-quality,ab-test,ux-review,change-validation,project-review,github-release,handoff,promo,suggest-next} \
    ~/.config/opencode/skills/
cp opencode-skills/commands/*.md ~/.config/opencode/commands/
```

Per project instead of global: copy into `.opencode/skills/` inside the
project. Project skills override global ones with the same id.

## Use this repository as a catalog

The repo ships `index.json`, so no copying is needed - point the config at the
raw base URL:

```jsonc
// ~/.config/opencode/opencode.json
{
  "$schema": "https://opencode.ai/config.json",
  "skills": ["https://raw.githubusercontent.com/MoistMalone76/opencode-skills/main/"]
}
```

Each entry in `index.json` lists `name`, `version` and `files`; bump the
version when a skill changes so OpenCode refreshes its cache.

## Verify

Start a new session (or `/reload`) and ask:

```
use the change-validation skill
```

or check that `@change-validation` autocompletes. The skill list in the
session shows each id with its description.

## Update / remove

- Copied folders: `git pull` in the clone, copy again, or delete the folder
  from `~/.config/opencode/skills`.
- Catalog: bump `version` in the repo's `index.json`; remove the URL from the
  `skills` array to uninstall.
- Command: delete `~/.config/opencode/commands/review.md`.

## Frontmatter reference

```markdown
---
name: UX Review                       # display name (optional)
description: When to use this skill    # advertised to the model; keep it concrete
metadata:
  opencode/autoinvoke: false          # hide from the model's list, load only by id
---
```

- The **id** comes from the path (`ux-review/SKILL.md` -> `ux-review`), not
  from `name`, and is case-sensitive.
- A skill without a `description` is not advertised to the model, but can
  still be loaded explicitly.
- `disable-model-invocation: true` has the same effect as
  `opencode/autoinvoke: false`.

## Pair with AGENTS.md

A skill is loaded when the model decides it is relevant. To make a step
mandatory, add a line to `AGENTS.md` (global or project):

```markdown
Before pushing any project to GitHub, load and follow the `github-release` skill.
```
