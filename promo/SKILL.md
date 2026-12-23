---
name: Promo
description: Build promo visuals that look like the actual product - capture the real interface when it is reachable, otherwise a faithful mock of its real UI filled with real content; never an abstract boxes-and-arrows diagram. Use when asked for a diagram, screenshot, banner or visualiser to promote a project.
---

# Promo

Promote with the product itself. The audience is people who will never
read a skill name, so show them what using it looks like.

## When

- The user asks for a diagram, screenshot, banner or visualiser to promote
  a project, release or feature.
- Not for internal docs diagrams - those may be abstract.

## The rule

- Show the actual interface: a real capture when the app is reachable,
  otherwise a faithful mock of its real UI (same layout, colours,
  typography) filled with real content from the session - actual results,
  actual tables, actual question text.
- Never ship a boxes-and-arrows workflow diagram as the promo unless the
  user explicitly asks for one.
- One idea per visual, readable at a glance by a non-developer.

## Process

1. **Look for the real thing first**: is the app or web UI running? What
   port or URL, and does it need a password or pairing link?
2. **If reachable**: open it in the browser, navigate to a page that shows
   the feature working, and capture it (`screenshot`; `fullPage` only when
   needed).
3. **If not**: build the mock as one self-contained HTML file styled like
   the real UI, using real content, open it, and capture it.
4. **Verify the capture**: no console errors, everything fits the viewport
   (`scrollHeight <= innerHeight`), text readable, nothing clipped.
5. **Save the PNG** beside the other docs assets and link it where it
   promotes - the README top, a release page or a post.
6. **Show the user before publishing.**

## Checklist

- [ ] Real UI if possible, faithful mock if not - never an abstract diagram.
- [ ] Real content, not lorem ipsum.
- [ ] No console errors; fits the viewport; nothing cut off.
- [ ] Understandable without technical context.
- [ ] Saved to docs/ and linked from the README or release.

## Pitfalls (learned the hard way)

- `fullPage` captures can duplicate fixed headers - prefer a viewport
  capture that fits.
- A preview tab can serve a stale document - close it and reopen.
- Hidden folders, paths outside the workspace and secret files are not
  readable by the browser tool.
- Never present a mock as a real screenshot: caption it for what it is.
