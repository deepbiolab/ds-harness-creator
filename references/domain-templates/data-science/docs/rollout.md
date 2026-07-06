# Rollout order — adopt the harness in layers

Don't switch on all four loops at once. Each phase delivers value alone and earns the trust
needed to automate the next. The ordering principle: **earn a reliable validator before you
automate anything above it.**

## Phase 1 — L1 coding loop (day 1)
Already works with Claude Code today. Adopt `rules/experiment-code.md`: seed everything,
config-driven, log every run. Nothing new to build — just discipline.
**Value:** faster, reproducible experiment code.

## Phase 2 — L2 scaffolding (week 1)
Add `experiment.yaml`, `experiments/leaderboard.md`, and the `/new-experiment` + `/run`
skills. Back the leaderboard with MLflow or W&B (see oss-references.md).
**Value:** every experiment is a self-contained, comparable object — no more scattered scripts.

## Phase 3 — validator first (weeks 2–3)  ← the keystone
Stand up the **Evaluator** and especially the **Reviewer** gate before automating more. This
is the DS analogue of getting a trustworthy test suite. Adopt `rules/data-code.md` and the
validity rubric.
**Value:** you can trust a reported win — leakage/CV/seed issues get caught, not shipped.
*Do not skip or reorder this — automating experiments without the validity gate manufactures
false confidence at scale.*

## Phase 4 — Runner automation (week 4)
Turn on unattended launch / monitor / retry / collect. Now approved experiments run without
babysitting.
**Value:** throughput — many experiments per day, hands-off.

## Phase 5 — L3 hypothesis planner (weeks 5–6)
Add `/hypothesis`: the agent does error analysis and proposes ranked experiments; the human
approves what runs. The human-in-the-loop gate stays firmly here.
**Value:** the agent becomes a research assistant, not just an executor.

## Phase 6 — L4 knowledge agent (weeks 6+)
Add lineage DAG + knowledge base + `/knowledge`. Experiments stop being 50 forgotten folders
and become compounding, queryable knowledge that feeds the planner.
**Value:** the durable asset — reusable scientific knowledge and experiment lineage.

## Guiding rule
Each phase must be trustworthy before the next automates on top of it. The Reviewer gate
(Phase 3) is the linchpin: everything above it is only safe because it exists.
