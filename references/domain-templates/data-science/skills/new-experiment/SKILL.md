---
name: new-experiment
description: "Layer 2 scaffolding. Turn an approved hypothesis into a runnable experiment: generate experiment.yaml, create the experiment directory, wire config, and register it in the leaderboard and lineage DAG. TRIGGER when the user approves an experiment from the plan (e.g. 'run exp 31')."
user-invocable: true
argument-hint: "[experiment id or hypothesis reference]"
allowed-tools: Read, Glob, Grep, Write, Edit, Bash
---

# New Experiment Skill (Experiment Loop — hours)

Scaffold one approved experiment. Assumes a human has approved it from
`experiments/hypothesis-plan.md`. This is the entry point to the Experiment Loop.

## Workflow

1. **Resolve** the experiment from `hypothesis-plan.md` (by id or hypothesis reference).
2. **Assign id**: next `exp-NN`.
3. **Generate spec**: write `experiments/exp-NN/experiment.yaml` from
   `@references/domain-templates/data-science/templates/experiment.yaml`, filled from the
   approved hypothesis: `hypothesis, dataset, features, preprocessing, model,
   hyperparameters, cv, metric, seed, derived_from`.
4. **Create structure**:
   ```
   experiments/exp-NN/
   ├── experiment.yaml
   ├── outputs/            # metrics.json, report.md, review.md, plots, run.log
   └── notes.md
   ```
5. **Wire config**: point the experiment at the right dataset/config; never hardcode paths
   (config-driven — see rules/experiment-code.md).
6. **Register**: add a `PENDING` row to `experiments/leaderboard.md` and a node to
   `knowledge/lineage.md` with `derived_from` set.

## Hand-off

Once scaffolded, hand to the **coding-agent** to implement (Layer 1), then the **runner** to
execute. Do not implement model code here — this skill only sets up the experiment object.

## Stop condition

`experiment.yaml` exists and validates, directory created, leaderboard + lineage updated.
