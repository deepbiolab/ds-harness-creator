# Hypothesis Plan

> Produced by: hypothesis-planner · Awaiting human approval of what to `Run`.
> Business goal: **[e.g. raise Spearman on virus clearance to 0.6]**
> Current best trusted: **exp-27 (spearman 0.48)**

## Error analysis (current state)
- Weakest slice: virus-B (spearman 0.31, n=180) — low sample size
- Calibration: predictions biased low in the high-clearance regime
- Reviewer flags carried over: exp-24 had group leakage (fixed), watch grouping
- [...]

## Candidate experiments (ranked)

### 1. exp-31 — per-virus models  ·  Confidence: Medium
- Hypothesis: per-virus models beat one global model on viruses with n<500 (falsifiable)
- Rationale: virus-B error concentrated in low-n slice; KB shows per-slice helped on n<500
- Change vs parent (exp-27): model granularity → per-virus
- Expected gain: +0.02–0.05 spearman overall; larger on virus-B
- Cost: ~1h

### 2. exp-32 — target transform  ·  Confidence: Low
- Hypothesis: log/rank target transform fixes the high-regime calibration bias
- Expected gain: +0.01–0.03; mainly calibration
- Cost: ~30m

### 3. exp-33 — RobustScaler on remaining features  ·  Confidence: Medium
- [...]

## Approval

Mark experiments to run (human):

- [ ] exp-31
- [ ] exp-32
- [ ] exp-33

> On approval, run `/new-experiment <id>` for each — that scaffolds and enters the Experiment
> Loop. Nothing runs until approved here.
