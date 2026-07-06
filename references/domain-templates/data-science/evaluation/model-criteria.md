# Evaluation Criteria: Model Quality

Used by the evaluator to grade a completed experiment. Every grade needs evidence
(a number, plot, or file path). Score /10; PASS = ≥6 and no critical issue.

| ID | Criterion | Pass condition | Fail condition | Priority |
|----|-----------|----------------|----------------|----------|
| M1 | Metric vs baseline | Primary metric improves vs the leaderboard baseline | No improvement or regression | P1 |
| M2 | Outside noise band | Δ lies outside the bootstrap CI / seed-fold variance | Δ within noise band | P1 |
| M3 | Uncertainty reported | CI + significance vs baseline reported | Bare point estimate only | P1 |
| M4 | Stability | Result holds across the configured seeds | High seed variance / cherry-picked | P2 |
| M5 | Per-slice honesty | Per-slice error reported; no slice silently broken | Aggregate-only, hides a broken slice | P2 |
| M6 | Calibration | Predictions not systematically biased, or bias documented | Undocumented systematic bias | P2 |
| M7 | Reproducible | metrics.json + seed + commit present and re-runnable | Missing provenance | P1 |

## Grading notes
- M1+M2 together: an improvement inside the noise band is **not** a win.
- Do not mark the hypothesis `Supported` here — that requires the Reviewer's VALID verdict.
- Worst-slice performance is part of the grade, not a footnote.
