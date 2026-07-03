# DS Harness Creator

English | [中文](README_CN.md)

> Generate a **Data Science Experiment Harness** (`.claude/`) for your DS/ML project — a
> four-layer, experiment-driven agent framework where the durable asset is *experimental
> knowledge* and the validator is a *scientific-validity review*, not a test suite.

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Compatible-purple.svg)](https://claude.ai)

---

## Why a DS-specific harness?

Andrew Ng's three nested loops (agentic coding · developer feedback · external feedback) come
from **software engineering**, where the goal is *correct code* and the cheap, reliable
validator is a **test suite**. A data scientist's goal is different — *knowledge discovery +
model performance + defensible conclusions*. The bottleneck isn't writing code; it's
**validating hypotheses**, and the validator isn't "tests pass" — a metric can be a mirage
(data leakage, a lucky seed, the wrong cross-validation).

So this harness reshapes three loops into **four**, and makes the validator a **scientific
review** (leakage / CV design / confidence intervals / seed stability). The asset shifts from
*code* to *experimental knowledge*.

---

## The four layers

```
Business Goal
   │
   ▼
Hypothesis Loop (days)      ← human + agent; agent proposes, human approves what runs
   │
   ▼
Experiment Loop (hours)     ← auto on approved experiments; gated by a validity review
   │
   ▼
Agent Coding Loop (minutes) ← fully automatic (write → run → fix → metrics)
   │
   ▼
Knowledge Loop (weeks)      ← lineage DAG + lessons learned; the memory feeding hypotheses
```

| Layer | Cadence | Autonomy | Stop condition |
|-------|---------|----------|----------------|
| Agent Coding Loop | minutes | **Auto** | Code runs & `metrics.json` emitted; or N retries → escalate |
| Experiment Loop | hours | **Auto on approval** | Evaluated **and** Reviewer verdict VALID/VALID_WITH_CAVEATS |
| Hypothesis Loop | days | **Human-in-the-loop** | Human approves experiments; hypothesis Supported/Refuted or plan exhausted |
| Knowledge Loop | weeks | **Human-curated** | Continuous; lessons promoted on sign-off |

---

## The agents

| Agent | Layer | Role |
|-------|-------|------|
| `hypothesis-planner` | L3 | Error analysis → ranked falsifiable hypotheses → experiment plan (proposes only) |
| `coding-agent` | L1 | Implements one approved experiment; spawns DS specialists |
| `runner` | L1/L2 | Launch / monitor / retry / collect — no manual SSH |
| `evaluator` | L2 | Metrics, statistical comparison (Δ vs baseline, CIs), error analysis, report |
| `reviewer` | L2 | **Validity gate** — leakage / CV / CI / seed / metric → VALID or INVALID |
| `knowledge` | L4 | Lineage DAG + knowledge base of lessons learned |

Specialists (spawned by `coding-agent`): `data-engineer`, `ml-engineer`, `data-analyst`.

**Why separation matters:** models cannot reliably grade their own work — they praise
mediocre output and skip edge cases (here: leakage, weak CV, cherry-picked seeds). Keeping the
`coding-agent` separate from the `evaluator` and `reviewer` is what makes results trustworthy.
Nothing is marked `Supported` without a validity verdict.

---

## The core artifacts (knowledge, not just code)

- `experiments/exp-NN/experiment.yaml` — the experiment object (hypothesis, dataset, features,
  model, CV, metric, seed, `derived_from`).
- `experiments/leaderboard.md` — ranked, **trust-gated** results.
- `knowledge/lineage.md` — the experiment DAG (`derived_from` / `changed`).
- `knowledge/kb.md` — lessons learned (observation → effect → confidence → evidence ids).

---

## Quick Start

```
/ds-harness-creator [target-directory]
```

### A day in the harness

```
Goal: raise Spearman on virus clearance to 0.6

/hypothesis          → planner proposes 8 experiments (error analysis + expected gain)
you approve          → exp-2, exp-5, exp-7
/new-experiment ×3   → scaffolds experiment.yaml + dirs + leaderboard rows
coding-agent + runner→ run to metrics
/evaluate-experiment → performance reports (Δ vs baseline, confidence intervals)
/review-experiment   → "exp-5 has CV leakage" → INVALID; exp-2, exp-7 → VALID
/knowledge-update    → lineage DAG + knowledge base updated
                       (afternoon: planner reads the updated KB, proposes 3 more…)
```

---

## Skills

`/hypothesis` · `/new-experiment` · `/run-experiment` · `/evaluate-experiment` ·
`/review-experiment` · `/knowledge-update` — plus base `start` / `checkpoint` / `resume` for
context management across long runs.

---

## Adoption order (roll out in layers)

Stand up the validator before automating on top of it — see
`references/domain-templates/data-science/docs/rollout.md`.

1. **L1 coding loop** — already works with Claude Code; adopt the reproducibility rules.
2. **L2 scaffolding** — `experiment.yaml` + leaderboard + `/new-experiment`, `/run-experiment`.
3. **Validator first** — Evaluator + **Reviewer** gate (the keystone; buy trust before more automation).
4. **Runner automation** — unattended launch/monitor/retry.
5. **L3 hypothesis planner** — agent proposes, human approves.
6. **L4 knowledge agent** — lineage DAG + lessons learned.

---

## Open-source tools to borrow from

Config: **Hydra** · Tracking/leaderboard: **MLflow**, **Weights & Biases**, **Aim** ·
Search: **Optuna**, **Ray Tune** · Data/experiment versioning & lineage: **DVC**, **lakeFS** ·
Pipeline DAGs: **Metaflow**, **ZenML**, **Kedro**, **Snakemake/Nextflow** (bioprocess-friendly).
The harness is the workflow *around* these tools, adding the Hypothesis / Reviewer / Knowledge
layers they don't provide. Mapping: `references/domain-templates/data-science/docs/oss-references.md`.

---

## Repository layout

```
ds-harness-creator/
├── SKILL.md                        # the /ds-harness-creator generator
├── references/
│   ├── base/                       # reusable core: planner/generator/evaluator, progress, safety, settings
│   ├── brainstorm/                 # 0→1 project discovery flow
│   ├── customizer/                 # generator prompts (agents/skills/rules/…)
│   └── domain-templates/
│       ├── data-science/           # ← the Experiment Harness
│       │   ├── agents/             # hypothesis-planner, coding-agent, runner, evaluator, reviewer, knowledge
│       │   ├── skills/             # hypothesis, new-experiment, run/evaluate/review-experiment, knowledge-update
│       │   ├── specialists/        # data-engineer, ml-engineer, data-analyst, mlops-dev
│       │   ├── rules/ · evaluation/ · templates/ · docs/
│       │   └── template.yaml
│       └── _dynamic/               # inference rules for unfamiliar DS layouts
└── tests/
```

---

## Reference

- Andrew Ng, *The Batch* (Jun 30, 2026) — three nested loops for building software.
- [Anthropic: Harness Design for Long-Running Apps](https://www.anthropic.com/engineering/harness-design-long-running-apps)

## License

MIT License — see [LICENSE](LICENSE).
