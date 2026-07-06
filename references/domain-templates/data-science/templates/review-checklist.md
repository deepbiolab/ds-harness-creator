# Scientific Review: exp-NN

> Produced by: reviewer (validity gate) · Report: `outputs/report.md`
> Stance: assume the improvement is an artifact until the evidence rules it out.

## 1. Data leakage
- [ ] No target leakage (no feature uses the label or future info) — evidence: `file:line`
- [ ] Preprocessing (scale/impute/feature-select) fit **inside** each fold, not on full data
- [ ] No duplicate rows across train/test
- [ ] No group leakage (same subject/virus/batch in both train and test) — grouped by `___`
- Findings: [...]

## 2. Cross-validation design
- [ ] CV scheme matches data structure (grouped/LOVO for grouped; time-series for temporal)
- [ ] Holdout untouched during development
- Findings: [...]

## 3. Uncertainty
- [ ] Bootstrap CI reported on the headline metric
- [ ] Claimed gain lies outside the CI / noise band
- [ ] Significance vs baseline (not a bare point estimate)
- Findings: [...]

## 4. Stability
- [ ] Multiple seeds run
- [ ] Seed/fold variance small relative to the claimed improvement
- [ ] Result is not seed-cherry-picked
- Findings: [...]

## 5. Metric appropriateness
- [ ] Correct metric for the goal
- [ ] Class imbalance / scaling handled
- [ ] Metric computed on the correct subset
- Findings: [...]

## Verdict

**[ VALID | VALID_WITH_CAVEATS | INVALID ]**

- Caveats (if any): [...]
- If INVALID — blocking flaw and required fix: [...]  → return to coding-agent / hypothesis-planner
- Cited code paths: [file:line, ...]

> Only VALID / VALID_WITH_CAVEATS results may be recorded by `/knowledge` and counted on the
> leaderboard's trusted column.
