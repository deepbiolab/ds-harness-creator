# Evaluation Criteria: Data Pipeline

Used by the evaluator to grade the data/feature pipeline behind an experiment. Evidence
required for every grade. Score /10; PASS = ≥6 and no critical issue.

| ID | Criterion | Pass condition | Fail condition | Priority |
|----|-----------|----------------|----------------|----------|
| P1 | Split integrity | Transforms fit inside the fold; holdout untouched | Preprocessing fit on full data | P1 |
| P2 | No group leakage | Groups kept on one side of every split | Same group in train and test | P1 |
| P3 | Idempotent | Re-running the pipeline reproduces outputs | Non-deterministic / fails on re-run | P2 |
| P4 | Schema validated | Column schemas defined and checked | Silent schema drift | P2 |
| P5 | Data versioned | Dataset referenced by name+version; raw immutable | Mutated raw data / unversioned | P2 |
| P6 | Transform logged | Dropped/imputed rows and steps logged | Silent data changes | P3 |

## Grading notes
- P1 and P2 are the leakage gate — a fail here caps the experiment at INVALID regardless of metric.
- This overlaps with the Reviewer's leakage section by design: evaluator flags it, Reviewer
  confirms and blocks.
