# Rule: Data & Pipeline Code (no leakage, reproducible data)

Scope: `src/data/**`, `pipelines/**`, `data/**`

Data code feeds every experiment. A leak here silently invalidates every result downstream.

## Must

- **Split first, transform inside the fold**: fit scalers, imputers, encoders, and feature
  selection on the training fold only, then apply to validation/test. Never fit on the full
  dataset.
- **Respect groups**: when rows share a subject/virus/batch, keep a group entirely on one side
  of any split (use group-aware splitters). Record the `group_key`.
- **Idempotent pipelines**: re-running produces the same output; safe to re-run.
- **Versioned data**: reference datasets by name + version (`virus_v5`); never mutate raw data
  in place. Keep `data/raw/` immutable, write to `data/processed/`.
- **Declared schemas**: define and validate column schemas; fail loudly on drift.

## Must not

- Leak the target or future information into features.
- Deduplicate/join in a way that copies test rows into train.
- Silently drop or impute without logging what changed.

## Why
This is the most common source of "great metric, worthless model." The Reviewer will read this
code path directly — make leakage impossible by construction, not by hope.
