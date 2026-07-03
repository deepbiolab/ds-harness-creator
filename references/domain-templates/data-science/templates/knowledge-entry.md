# Knowledge Base

> Maintained by the knowledge agent. Each entry is a lesson backed by trusted experiments.
> A claim with no experiment ids behind it is an opinion, not knowledge.

## Entry format

```
Observation:  <what was varied>
Effect:       <consistent effect on the metric/goal>
Confidence:   High | Medium | Low   (evidence-weighted)
Scope:        <when it holds — dataset, regime, n range>
Evidence:     exp-IDs (count, all VALID/VALID_WITH_CAVEATS)
Contradicts:  <any conflicting evidence>  (surface, don't bury)
```

## Entries

### Adding conductivity features
- Observation: add conductivity features to the feature set
- Effect: consistently hurts Spearman
- Confidence: High
- Scope: virus_v5, all viruses
- Evidence: exp-12, exp-19-abl, exp-33 (3 experiments, all VALID)
- Contradicts: none

### Per-virus models on small data
- Observation: separate model per virus vs one global model
- Effect: better on viruses with n<500; neutral/worse above
- Confidence: Medium
- Scope: n<500 slices
- Evidence: exp-31, exp-38, ... (needs more evidence to reach High)
- Contradicts: exp-45 (global model won on virus-C, n=210) → open question for planner

### TabPFN
- Observation: TabPFN vs gradient boosting
- Effect: competitive only when n<500
- Confidence: High
- Scope: small tabular datasets
- Evidence: [...]

## Open questions (contradictions for the hypothesis-planner)
- Per-virus vs global on 200<n<500: mixed evidence (exp-31 vs exp-45) — design a decisive test.
