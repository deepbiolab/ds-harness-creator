# The DS Experiment Harness — architecture, autonomy, stop conditions

## Why a different harness

Andrew Ng's three nested loops (agentic coding · developer feedback · external feedback) come
from software engineering, where the goal is *correct code* and the cheap, reliable validator
is a **test suite**. A data scientist's goal is different — *knowledge discovery + model
performance + defensible conclusions*. The bottleneck is not writing code; it is validating
hypotheses. And the validator is not "tests pass" — a metric can be a mirage (leakage, lucky
seed, wrong CV).

So we reshape three loops into **four**, and make the validator a **scientific-validity
review** rather than a test suite. The durable asset shifts from *code* to *experimental
knowledge*.

```
Business Goal
   │
   ▼
Hypothesis Loop (days)      ← human + agent collaborate; agent proposes, human approves
   │
   ▼
Experiment Loop (hours)     ← auto on approved experiments; gated by validity review
   │
   ▼
Agent Coding Loop (minutes) ← fully automatic
   │
   ▼
Execution Layer
```

A fourth loop wraps all of it:

```
Knowledge Loop (weeks)      ← accumulate lineage + lessons; the memory that feeds Hypotheses
```

## The four layers

| Layer | Loop | Cadence | Who drives | Agents | Stop condition |
|-------|------|---------|-----------|--------|----------------|
| L1 | Agent Coding Loop | minutes | Agent (auto) | coding-agent, runner, + specialists | Code runs & `metrics.json` emitted; or N retries exhausted → escalate |
| L2 | Experiment Loop | hours | Agent (auto on approved) | evaluator, reviewer | Run evaluated **and** Reviewer verdict VALID/VALID_WITH_CAVEATS |
| L3 | Hypothesis Loop | days | **Human + agent** | hypothesis-planner | Human approves which experiments run; hypothesis marked Supported/Refuted or plan exhausted |
| L4 | Knowledge Loop | weeks | Agent + human curation | knowledge | Continuous; lessons promoted to KB on human sign-off |

## What is auto vs human-in-the-loop

- **Fully auto (L1):** writing/fixing code, running, retrying, collecting metrics. The data
  scientist does not participate.
- **Auto on approval (L2):** once a human approves an experiment, scaffold → code → run →
  evaluate → review runs without hand-holding. The **Reviewer gate** is the safety valve that
  makes this safe to automate — nothing is recorded as a real result without it.
- **Human-in-the-loop (L3):** the human owns hypotheses and approves what runs. The agent is a
  research assistant here, not a decider. This is the single most important gate.
- **Human-curated (L4):** the agent accumulates lineage and lessons; the human signs off on
  promoting high-confidence claims.

## The agents

| Agent | Layer | Role |
|-------|-------|------|
| hypothesis-planner | L3 | Error analysis → ranked falsifiable hypotheses → experiment plan (proposes only) |
| coding-agent | L1 | Implements one approved experiment; spawns DS specialists |
| runner | L1/L2 | Launch / monitor / retry / collect — no manual SSH |
| evaluator | L2 | Metrics, statistical comparison, error analysis, report |
| reviewer | L2 | **Validity gate** — leakage / CV / CI / seed / metric → VALID or INVALID |
| knowledge | L4 | Lineage DAG + knowledge base of lessons |

Specialists (spawned by coding-agent): `data-engineer`, `ml-engineer`, `data-analyst`.

## The core artifacts (knowledge, not just code)

- `experiments/exp-NN/experiment.yaml` — the experiment object (spec).
- `experiments/leaderboard.md` — ranked, trust-gated results.
- `knowledge/lineage.md` — the experiment DAG (`derived_from` / `changed`).
- `knowledge/kb.md` — lessons learned (observation → effect → confidence → evidence ids).

## A day in the harness

```
Morning:  goal "raise Spearman to 0.6"
   /hypothesis        → planner proposes 8 experiments (error analysis + expected gain)
   human approves     → exp-2, exp-5, exp-7
   /new-experiment ×3 → scaffolds experiment.yaml + dirs + leaderboard rows
   coding-agent + runner → run to metrics
   /evaluate          → performance reports (Δ vs baseline, CIs)
   /review            → "exp-5 has CV leakage" → INVALID, back to fix; exp-2, exp-7 VALID
   /knowledge         → lineage + KB updated
Afternoon:
   /hypothesis        → planner reads updated KB, proposes 3 more
   ... loop continues
```

## Generator-Evaluator separation (retained)

The coding-agent never grades its own work — Evaluator and Reviewer are separate agents.
Models praise their own output and skip edge cases; separation is what makes the metric and
the validity verdict trustworthy. This principle from the base architecture carries straight
into the DS harness, sharpened by the Reviewer's leakage/CV focus.
