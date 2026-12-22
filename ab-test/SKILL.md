---
name: Skill A/B Test
description: Judge a skill with a measured A/B - isolated arms, identical prompts, seeded traps and an honest delta - instead of trusting a demo. Use before trusting, trimming or publishing a skill.
---

# Skill A/B Test

A skill earns its place only if the output changes. Measure it.

## Method

1. **Isolate**: two copies of the same input; the arms never share files.
2. **Seed traps** with known ground truth (boundary bug, missing data,
   hostile input, ambiguous requirement) and write the **answer key
   first**.
3. **Identical prompt**: same task and constraints in both arms; the only
   difference is "load skill X" vs "do not load any skill".
4. **Same model and agent** for both arms.

Score per trap (found / partial / missed), plus false positives, and
whether the agent kept honest red results or weakened them to go green.

## Verdict rules

- **Delta** = traps only the skill arm found (and the reverse).
- A delta of 0-1 on an easy task does not prove the skill useless - it
  means the task is too easy. Try a harder one before deciding.
- n=1 is directional, not proof. Say so.
- Never report "the skill works" without the numbers.
- Recommend: keep / trim to what earned its keep / drop.

## Report

```
SKILL: <id> | TASK: <one line> | MODEL: <...>
TRAPS (answer key): <n>
BASELINE: <found>/<n> + <extras>
WITH SKILL: <found>/<n> + <extras>
DELTA: <...>
VERDICT: keep | trim | drop - <why>
```
