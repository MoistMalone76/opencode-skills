---
name: Data Quality
description: Validate a dataset before using it - shape, units, ranges, missing values, duplicates, CRS, provenance and licence - and report what is usable, what is suspect and what must be excluded. Use before analysis or ingestion, or when results look wrong.
---

# Data Quality

Trust is earned per dataset, per column. Check before you compute.

## When

- Before analysing or ingesting a dataset.
- When numbers look wrong - before blaming the code.
- When combining sources (CRS, units, time zones).

## Process

1. **Identify**: source, licence, version/date, checksum, who produced it
   and how. Unknown means say so - never assume.
2. **Shape**: row/column counts, dtypes, are the keys unique?
3. **Units and ranges**: for every numeric column - unit, min/max,
   plausible bounds (latitude -90..90, probability 0..1). Flag values
   outside the bounds.
4. **Missing**: count per column, look for patterns (random? whole
   blocks?), keep "unknown" distinct from zero.
5. **Duplicates**: exact and by key; drop with a stated rule, not silently.
6. **CRS and time**: one documented coordinate reference system;
   timestamps with a timezone.
7. **Cross-check**: totals reconcile, spot-check rows against the source,
   compare with the previous version.
8. **Verdict per column**: usable / usable with caveat / exclude - and
   write it down.

## Rules

- Never silently drop or repair rows: record what was excluded and why.
- Tag derived outputs by provenance: measured vs modelled
  ("planning-grade").
- Make the validation reproducible - assert it in code (pandera or plain
  asserts), not by eyeballing.
- Small data: open it. Large data: sample rows and check distributions.

## Report

```
DATASET: <name, source, version, licence>
SHAPE: <rows x cols> | CHECKSUM: <...>
USABLE: <columns>
CAVEATS: <column - issue - handling>
EXCLUDED: <rows/columns - reason>
NEXT: <proceed | fix source | ask>
```
