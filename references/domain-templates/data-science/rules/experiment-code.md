# Rule: Experiment Code (reproducibility)

Scope: `src/ml/**`, `experiments/**`

An experiment's code must be reproducible and config-driven. Trust in every downstream loop
depends on it.

## Must

- **Seed everything** from `experiment.yaml` (`seed` / `seeds`): Python `random`, NumPy, the
  framework (torch/tf), and any dataloader shuffling. Record the seed(s) in outputs.
- **Config-driven**: read dataset, features, model, hyperparameters, CV, and paths from
  `experiment.yaml`. No hardcoded paths, no magic constants in code.
- **Log every run**: write `metrics.json` + a provenance block (git commit, seed, config hash,
  hardware, timing) to `experiments/exp-NN/outputs/`.
- **Isolate the holdout**: never read the holdout/test split during development or tuning.
- **Deterministic where feasible**: set deterministic flags; document any unavoidable
  nondeterminism.

## Must not

- Train on test data (in any form, including tuning on it).
- Run experiments without logging (untracked runs are not evidence).
- Fit preprocessing on the full dataset before splitting (see evaluation-code.md — leakage).
- Hardcode dataset paths or hyperparameters inside model code.

## Why
The Reviewer and Knowledge loops only count results they can trust and re-run. A result with
no seed, no config, and no log is not a result.
