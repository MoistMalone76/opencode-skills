---
name: Perf
description: Investigate and improve performance with numbers - establish a baseline, profile, find the hot path, change one thing, re-measure and guard with a benchmark. Use when something is slow, before optimizing, or when a change may cost speed.
---

# Perf

No optimization without a measurement. The order is always: measure,
profile, change one thing, re-measure.

## When

- Something is slow, or a change might make it slower.
- Before "optimizing" anything: most guesses about hotspots are wrong.
- Not for wrong behaviour (`debugging`) - wrong output is a bug, not a
  perf issue.

## Process

1. **Define the metric**: what is slow, for whom, how much is acceptable?
   Wall time, p95 latency, memory or throughput. One number.
2. **Baseline**: measure the current code with a realistic input, repeated
   (at least 5 runs, report median and range). Record the exact command.
3. **Profile, do not guess**: cProfile / py-spy, the browser performance
   tab, `time` around phases. Rank by self or cumulative time.
4. **Find the hot path**: the top 1-3 entries that are your code, not the
   framework. State the hypothesis: "X is called N times, each doing Y".
5. **Change one thing**: the smallest change that addresses the hot path,
   kept reviewable.
6. **Re-measure** with the same command and input. Report the delta in
   numbers: "median 4.2 s -> 1.8 s over 10 runs".
7. **Guard it**: a benchmark test or a recorded number in the docs, so the
   win is not silently undone later.
8. Report, then run `change-validation`.

## Rules

- Correctness first: a faster wrong answer is a bug.
- Same input, machine and command before and after, or the numbers are
  noise.
- Watch memory and I/O too, and the p95 - not only the best run.
- Prefer algorithmic fixes (complexity, fewer passes, caching) over
  micro-tuning; micro-optimize only once the algorithm is right.
- Stop when the target is met - further work needs a new metric.

## Report

```
TARGET: <metric> from <baseline> to <goal>
BASELINE: <number> (<n> runs, <input>)
PROFILE: <top hot spots with time or %>
CHANGE: <what and why>
AFTER: <number> (same setup) - <x% faster / smaller>
GUARD: <benchmark test or recorded number>
RISK LEFT: <what was not measured>
```
