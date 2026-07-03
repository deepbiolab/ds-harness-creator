# Open-source projects to borrow from

The harness is a set of conventions + agents, not a new framework. Wire it to mature tools
rather than reinventing them. Each entry: what to borrow, and which layer it serves.

## L1 — config-driven runs
- **Hydra / OmegaConf** — compose `experiment.yaml`-style configs; sweep over overrides.
  Borrow: config-first experiments so nothing is hardcoded (our `experiment.yaml` mirrors this).

## L2 — experiment tracking & leaderboard
- **MLflow** — runs, params, metrics, artifacts, model registry. Borrow: the run record and a
  queryable leaderboard backing `leaderboard.md`.
- **Weights & Biases** — tracking + sweeps + report UI. Borrow: rich per-run dashboards and
  sweep orchestration for the Runner.
- **Aim** — open-source, self-hosted run comparison. Borrow: fast local metric comparison.
- **Sacred + Omniboard** — captures config/seed/source per run. Borrow: reproducibility
  provenance (seed, git commit) — exactly what the Runner records.

## L2 — hyperparameter / search loops
- **Optuna** — define-by-run hyperparameter search with pruning. Borrow: the inner search loop
  when an experiment is "tune X".
- **Ray Tune** — distributed search + schedulers. Borrow: scaling the Runner across a cluster.

## L2/L4 — data & experiment versioning, lineage
- **DVC** — git-for-data + pipeline stages + experiment tracking. Borrow: dataset versioning
  (`virus_v5`) and reproducible pipeline DAGs; pairs with our lineage.md.
- **lakeFS** — git-like versioning over object stores. Borrow: immutable, versioned raw data.

## L3/L2 — pipeline DAGs & orchestration
- **Metaflow** — human-centric DAGs with built-in versioning/resume. Borrow: experiment-as-DAG
  and resumable runs.
- **ZenML / Kedro** — opinionated ML pipeline structure + lineage. Borrow: pipeline conventions
  and artifact lineage feeding the Knowledge loop.
- **Snakemake / Nextflow** — reproducible scientific workflow DAGs (strong in bioinformatics /
  bioprocess). Borrow: dependency-driven, reproducible multi-step experiments — a natural fit
  for bioprocess modeling.

## L4 — knowledge & registry
- **MLflow Model Registry** — staged, versioned model lineage. Borrow: promotion/sign-off flow
  mirroring our human-curated knowledge promotion.

## How to adopt
Start with one L2 tracker (MLflow or W&B) behind the leaderboard, Hydra for configs, and DVC
for data versioning. The agents write to and read from these — the harness is the workflow
*around* them, adding the Hypothesis/Reviewer/Knowledge layers those tools don't provide.
