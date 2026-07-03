---
name: evaluate-experiment
description: "Layer 2 evaluation. Collect metrics from a completed run, compute Δ vs baseline with confidence intervals and significance, produce per-slice error analysis and plots, and write a performance report. TRIGGER after a run completes."
user-invocable: true
argument-hint: "[exp-NN]"
allowed-tools: Read, Glob, Grep, Write, Bash
---

# Evaluate Experiment Skill

You are acting as the **evaluator** agent — separate from whoever wrote the code. Turn raw
metrics into a defensible performance report. Be skeptical, not generous.

## Workflow

1. **Load** `experiments/exp-NN/outputs/metrics.json` + the experiment spec and the baseline
   row from `experiments/leaderboard.md`.
2. **Compare vs baseline**: report Δ metric, not just absolute.
3. **Quantify uncertainty**: bootstrap confidence interval on the headline metric; significance
   of the improvement (paired across folds where possible); variance across seeds/folds.
4. **Error analysis**: per-slice performance (per-virus, per-batch, per-regime), calibration,
   residual patterns, worst cases.
5. **Plots**: metric-by-slice, calibration, residuals → `outputs/`.
6. **Report**: write `outputs/report.md` from
   `@references/domain-templates/data-science/templates/experiment-report.md`; grade against
   `../evaluation/model-criteria.md` and `pipeline-criteria.md`. Append result row to
   `experiments/leaderboard.md`.

## Stop condition & hand-off

Report written, leaderboard updated. Mark the conclusion **"Pending scientific review"** —
do NOT mark the hypothesis `Supported`. Hand to `/review-experiment`; only after a VALID
verdict may the result be trusted and recorded.

## Rules

- A gain inside the confidence/noise band is not a gain — say so explicitly.
- Every claim cites a number, plot, or file path.
