---
name: ds-harness-creator
description: "Generate a Data Science Experiment Harness (.claude/) for a DS/ML project: a four-layer, experiment-driven agent framework (Hypothesis -> Experiment -> Coding loops + a Knowledge base). TRIGGER when the user wants to set up AI-assisted structure for a data-science / ML / research project, mentions 'experiment harness', 'ML harness', 'scaffold DS project', or wants agents to run experiments and accumulate knowledge."
argument-hint: "[target-directory]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, WebSearch, Agent
---

# DS Experiment Harness Creator

Generate a customized Claude Code harness for a **data science / ML** project. Unlike a
software harness (asset = code, validator = test suite), a DS harness treats **experimental
knowledge** as the asset and a **scientific-validity review** as the validator.

## Quick Start

```
/ds-harness-creator [target-dir]
```

- **With argument**: use the specified directory
- **Without argument**: ask for the target directory
- **New project (0→1)**: brainstorm the goal, datasets, and metric, then scaffold
- **Existing project (1→N)**: auto-detect layout and set up around it

---

## What it generates: the four-layer Experiment Harness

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
| Agent Coding Loop | minutes | Auto | Code runs & `metrics.json` emitted; or N retries → escalate |
| Experiment Loop | hours | Auto on approval | Evaluated **and** Reviewer verdict VALID/VALID_WITH_CAVEATS |
| Hypothesis Loop | days | **Human-in-the-loop** | Human approves experiments; hypothesis Supported/Refuted or plan exhausted |
| Knowledge Loop | weeks | Human-curated | Continuous; lessons promoted on sign-off |

Full architecture: `references/domain-templates/data-science/docs/experiment-harness.md`.

### Agents (6)

| Agent | Layer | Role |
|-------|-------|------|
| `hypothesis-planner` | L3 | Error analysis → ranked falsifiable hypotheses → experiment plan (proposes only) |
| `coding-agent` | L1 | Implements one approved experiment; spawns DS specialists |
| `runner` | L1/L2 | Launch / monitor / retry / collect — no manual SSH |
| `evaluator` | L2 | Metrics, statistical comparison, error analysis, report |
| `reviewer` | L2 | **Validity gate** — leakage / CV / CI / seed / metric → VALID or INVALID |
| `knowledge` | L4 | Lineage DAG + knowledge base of lessons |

Specialists spawned by `coding-agent`: `data-engineer`, `ml-engineer`, `data-analyst`.

### Skills (experiment lifecycle)

`/hypothesis` → `/new-experiment` → `/run-experiment` → `/evaluate-experiment` →
`/review-experiment` → `/knowledge-update`, plus base `start` / `checkpoint` / `resume`.

**Why the Generator and Evaluator/Reviewer are separate agents:** a model cannot reliably
grade its own work — it praises mediocre output and skips edge cases (here: leakage, weak CV,
lucky seeds). Separation is what makes the metric and the validity verdict trustworthy.

---

## Workflow

### 1. Parse arguments
Validate the target path; if not provided, ask:
```
Where should I generate the harness?
A) Current directory: .
B) Specify path: [input]
C) New project: [name]
```

### 2. Analyze the target
Auto-detect DS signals (see `data-science/template.yaml` → `detection`):
`*.ipynb`, `pyproject.toml`/`requirements.txt`, `experiment.yaml`, dirs like `notebooks/`,
`experiments/`, `src/ml/`, `pipelines/`, `data/`, and deps like `torch`, `scikit-learn`,
`mlflow`, `optuna`, `hydra-core`. Produce an analysis report → user confirms.

For a new project, briefly brainstorm: **business goal, dataset(s), primary metric, CV
structure** (grouped? temporal?) — these seed the first `experiment.yaml` and the leaderboard.

### 3. Select specialists
```
Detected: Data Science / ML project

Core agents (fixed): hypothesis-planner, coding-agent, runner, evaluator, reviewer, knowledge

Specialists (adjustable):
  [√] data-engineer   data/feature pipelines, leakage prevention
  [√] ml-engineer     model + training + experiments
  [√] data-analyst    exploratory & error analysis, reporting
  [ ] mlops-dev       deployment/serving (optional — outside the core experiment loop)

A) Use recommended   B) Adjust   C) Add custom
```

### 4. Generate the harness (parallel)
Use subagents to write components in parallel from
`references/domain-templates/data-science/`:
- Agents (6) → `.claude/agents/`
- Experiment skills (6) + base progress skills → `.claude/skills/`
- Rules (`experiment-code`, `data-code`, `notebook-code`) → `.claude/rules/`
- Evaluation criteria (model / pipeline / validity) → `.claude/evaluation/`
- Templates (experiment.yaml, report, review, leaderboard, lineage, hypothesis-plan, kb) → `.claude/templates/`
- Docs (experiment-harness, oss-references, rollout) → `.claude/docs/`
- Safety hooks + base settings → `.claude/hooks/`, `.claude/settings.json`
- Project dirs: `experiments/`, `knowledge/`, `data/{raw,processed}`, `notebooks/`, `src/{ml,data}/`

### 5. Post-generation guidance
```
✅ Harness generated at [target-dir]/.claude/

Next steps:
1. cd [target-dir] && claude
2. Set your business goal, then run /hypothesis
3. Approve experiments → /new-experiment → /run-experiment → /evaluate → /review → /knowledge
   (Recommended adoption order: docs/rollout.md — stand up the Reviewer gate before automating.)
```

---

## Key principles

1. **Experiment-driven**: the unit of work is an experiment (`experiment.yaml`), not a script.
2. **Validity gate before automation**: the Reviewer (leakage/CV/CI/seed) is the cheap,
   reliable validator — the DS analogue of a passing test suite. Nothing is `Supported` without it.
3. **Human owns hypotheses**: the agent proposes and executes; the human approves what runs.
4. **Knowledge compounds**: lineage DAG + KB turn finished experiments into reusable knowledge,
   not 50 forgotten folders.
5. **Generator ≠ Evaluator**: never the same agent.

---

## Reference

- Andrew Ng, *The Batch* — three nested loops for building software (the starting framework).
- [Anthropic: Harness Design for Long-Running Apps](https://www.anthropic.com/engineering/harness-design-long-running-apps)
