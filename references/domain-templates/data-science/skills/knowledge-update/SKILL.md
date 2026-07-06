---
name: knowledge-update
description: "Layer 4. Update the experiment lineage DAG and the knowledge base of lessons learned from trusted experiments. TRIGGER after a VALID review, or when the user asks to consolidate what has been learned / update the knowledge base."
user-invocable: true
argument-hint: "[exp-NN | 'consolidate']"
allowed-tools: Read, Glob, Grep, Write, Edit
---

# Knowledge Update Skill (Knowledge Loop — weeks)

You are acting as the **knowledge** agent. Turn finished experiments into reusable knowledge
so findings survive past the folder that produced them. Record evidence only from experiments
the Reviewer marked VALID or VALID_WITH_CAVEATS.

## Two modes

### Incremental (argument = exp-NN, after a VALID review)
1. Read `experiments/exp-NN/outputs/{report.md,review.md}` and its `experiment.yaml`.
2. Update `knowledge/lineage.md`: ensure the node exists with `derived_from` and `changed:`.
   Mark INVALID experiments as attempted-and-refuted (kept in the DAG, not promoted to claims).
3. Update `knowledge/kb.md`: add/strengthen the relevant observation entry
   (observation → effect → confidence → evidence experiment ids). Use
   `@references/domain-templates/data-science/templates/knowledge-entry.md`.

### Consolidate (argument = 'consolidate', periodic)
1. Merge duplicate observations; recompute confidence from evidence count and consistency.
2. Surface **contradictions** (an effect supported by some experiments, refuted by others) for
   the Hypothesis Planner to resolve — do not silently overwrite.
3. Promote recurring patterns to durable lessons ("per-virus models beat global on n<500 —
   8 experiments"); flag high-confidence promotions for human sign-off.
4. Archive dead branches of the experiment tree.

## Outputs

- `knowledge/lineage.md` — experiment DAG (templates/experiment-lineage.md).
- `knowledge/kb.md` — knowledge entries (templates/knowledge-entry.md).

## Rules

- Every claim cites the experiment ids behind it. No ids → not knowledge.
- Confidence is evidence-weighted; contradictions are surfaced, never buried.
