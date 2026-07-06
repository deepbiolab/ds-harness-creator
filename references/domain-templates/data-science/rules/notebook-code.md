# Rule: Notebook Code

Scope: `notebooks/**`

Notebooks are for exploration and reporting, not the system of record. Keep them honest.

## Must

- **Run top-to-bottom**: a notebook must produce its results from a clean kernel, in order.
  No hidden state, no out-of-order cell dependence.
- **Config over constants**: pull dataset/experiment references from config or `experiment.yaml`,
  not copy-pasted magic values.
- **Promote reusable logic**: once analysis code is reused, move it into `src/` and import it —
  don't fork it across notebooks.
- **Seed** any randomness so plots/numbers are reproducible.

## Must not

- Hold the source of truth for a metric only in notebook output — write it to `outputs/`.
- Leave the holdout exposed in an exploratory notebook.
- Present numbers without the code that produced them.

## Why
Exploratory work is where leakage and cherry-picking sneak in. A notebook that can't re-run
cleanly can't be reviewed, and an unreviewable result doesn't become knowledge.
