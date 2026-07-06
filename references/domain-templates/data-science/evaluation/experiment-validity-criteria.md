# Evaluation Criteria: Experiment Validity (Reviewer rubric)

The Reviewer's gradable rubric — the harness's validator. This is what makes a metric
*trustworthy*, the DS analogue of a passing test suite. Any P1 fail → verdict INVALID.

| ID | Criterion | VALID condition | INVALID condition | Priority |
|----|-----------|-----------------|-------------------|----------|
| V1 | No target leakage | No feature uses the label or future information | Any target/future leak | P1 |
| V2 | Preprocessing isolation | Scale/impute/select fit inside each fold | Fit on full dataset before split | P1 |
| V3 | No group leakage | Groups confined to one split side | Same subject/virus/batch in train & test | P1 |
| V4 | Holdout untouched | Holdout unseen during dev/tuning | Holdout used to guide decisions | P1 |
| V5 | CV appropriate | Scheme matches data structure (grouped/temporal) | Plain k-fold on grouped/temporal data | P1 |
| V6 | Uncertainty | Gain outside bootstrap CI; significance shown | Point estimate only / within noise | P1 |
| V7 | Seed stability | Multiple seeds; variance < claimed gain | Single/cherry-picked seed | P2 |
| V8 | Metric correctness | Right metric, right subset, imbalance handled | Wrong/mis-scoped metric | P2 |

## Verdict mapping
- All P1 pass, P2 pass → **VALID**
- All P1 pass, a P2 caveat → **VALID_WITH_CAVEATS** (note the caveat)
- Any P1 fail → **INVALID** (blocking; return with the specific fix and cited code path)

## Principle
Cite the exact code path for every finding. The gate is only credible if it points at the
leak, not at a vibe.
