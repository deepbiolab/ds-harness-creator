# Experiment Report: exp-NN

> Produced by: evaluator · Status: **Pending scientific review**
> Spec: `experiments/exp-NN/experiment.yaml` · Run: `outputs/run.log`

## Hypothesis
[The falsifiable statement under test]

## Headline result

| Metric | Baseline | This experiment | Δ | 95% CI (Δ) | Significant? |
|--------|----------|-----------------|-----|------------|--------------|
| spearman (primary) | 0.42 | 0.48 | +0.06 | [+0.02, +0.09] | yes |
| rmse | ... | ... | ... | ... | ... |

- Baseline reference: exp-MM (leaderboard row)
- Bootstrap CI method / n resamples: [...]
- Seed/fold variance: [std across seeds/folds]

## Per-slice error analysis

| Slice | n | Metric | vs overall | Notes |
|-------|---|--------|-----------|-------|
| virus-A | ... | ... | ... | ... |
| virus-B | ... | ... | worst slice | low n |

Plots: `outputs/metric-by-slice.png`, `outputs/calibration.png`, `outputs/residuals.png`

## Calibration & residuals
[Systematic bias? Heteroscedasticity? Worst cases?]

## Grading (model-criteria.md / pipeline-criteria.md)

| Criterion | Pass/Fail | Score | Evidence |
|-----------|-----------|-------|----------|
| ... | ... | .../10 | file/number |

## Verdict (quantitative)
- Metric verdict: [improves / no change / regresses] vs baseline
- Is the gain outside the noise band? [yes/no]
- **Conclusion: Pending scientific review** (Reviewer must sign off before `Supported`)

## Next
Hand to `/review-experiment exp-NN`.
