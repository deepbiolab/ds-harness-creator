# Experiment Lineage (DAG)

> Maintained by the knowledge agent. Experiments form a tree/DAG, not 50 flat folders.
> Each node records what changed from its parent so any result is traceable.

## Tree

```
exp-05  baseline
├── exp-12  changed: +conductivity features      [Refuted, VALID]
│   └── exp-19  changed: RobustScaler             [Supported, VALID]
│       └── exp-27  changed: +AA features         [Supported, VALID]  ← current best
│           ├── exp-31  changed: per-virus model  [PENDING]
│           └── exp-32  changed: target transform [PENDING]
└── exp-08  changed: LightGBM instead of CatBoost [Refuted, VALID]
```

## Node table

| Exp | derived_from | changed | status | validity |
|-----|--------------|---------|--------|----------|
| exp-05 | — | baseline | Supported | VALID |
| exp-12 | exp-05 | +conductivity | Refuted | VALID |
| exp-19 | exp-12 | RobustScaler | Supported | VALID |
| exp-27 | exp-19 | +AA features | Supported | VALID |
| exp-31 | exp-27 | per-virus model | PENDING | PENDING |

## Dead branches (archived)
- exp-08 subtree — LightGBM consistently underperforms CatBoost here (see kb.md).
