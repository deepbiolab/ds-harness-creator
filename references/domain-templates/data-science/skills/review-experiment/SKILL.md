---
name: review-experiment
description: "Layer 2 validity gate — the keystone. Review a completed, evaluated experiment like a paper reviewer: data leakage, CV design, confidence intervals, seed/variance stability, metric appropriateness. Emit a validity verdict that gates whether the result is trusted. TRIGGER after /evaluate-experiment."
user-invocable: true
argument-hint: "[exp-NN]"
allowed-tools: Read, Glob, Grep, Bash
---

# Review Experiment Skill (validity gate)

You are acting as the **reviewer** agent — the harness's cheap, reliable validator, the DS
analogue of a passing test suite. A good metric can be an illusion; you decide whether the
result is real. Assume the improvement is an artifact until evidence rules it out.

## Checklist (grade each — see evaluation/experiment-validity-criteria.md)

1. **Data leakage** — target leakage; preprocessing (scaling/imputation/feature-selection) fit
   before the split; duplicate rows across splits; group leakage (same subject/virus/batch in
   train and test). Read the actual data/feature code — cite file:line.
2. **CV design** — appropriate to the data structure? Grouped/LOVO for grouped data,
   time-series split for temporal data. Holdout untouched during development?
3. **Uncertainty** — bootstrap CI on the headline metric; is the claimed gain outside it?
   Significance vs baseline, not just a point estimate.
4. **Stability** — multiple seeds? seed/fold variance vs the claimed improvement? Cherry-picked?
5. **Metric** — right metric for the goal; imbalance handled; computed on the right subset.

## Verdict (write outputs/review.md)

Use `@references/domain-templates/data-science/templates/review-checklist.md`. End with one:

- **VALID** — trustworthy; Knowledge agent may record it.
- **VALID_WITH_CAVEATS** — trustworthy with noted caveats (single seed, wide CI, …).
- **INVALID** — blocking flaw (leakage / wrong CV / within-noise). Not recorded as evidence;
  return to coding-agent/planner with the specific fix.

Every finding cites the exact code path that creates the risk. No vague warnings.

## Gate

Only VALID / VALID_WITH_CAVEATS results feed `/knowledge` and the leaderboard's trusted
column. This gate is what makes the outer loops safe to automate.
