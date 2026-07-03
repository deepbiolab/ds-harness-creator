---
name: hypothesis
description: "Layer 3 planning. Run error analysis on current results and produce a ranked list of falsifiable hypotheses with candidate experiments and expected gain. TRIGGER when the user asks why performance is stuck, what to try next, or to plan experiments. Proposes only — human approves what runs."
user-invocable: true
argument-hint: "[business-goal or 'why is X weak?']"
allowed-tools: Read, Glob, Grep, Write, WebSearch
---

# Hypothesis Skill (Hypothesis Loop — days)

You are acting as the **hypothesis-planner** agent. Turn current results into a plan of what
to try next and why. You do not write model code or launch runs — you produce a ranked plan
and stop for human approval (the harness's main human-in-the-loop gate).

## Workflow

1. **Load state**: read the business goal (argument), `experiments/leaderboard.md`, recent
   `experiments/exp-*/outputs/{report.md,review.md}`, and `knowledge/kb.md`.
2. **Error analysis**: identify where the model is weakest — per-slice error (per-virus,
   per-batch, per-regime), sample-size effects, calibration, distribution shift, and failure
   modes the Reviewer flagged before.
3. **Generate hypotheses**: each falsifiable ("AA concentration improves prediction"), each
   grounded in evidence. Do not re-propose ideas the knowledge base marks refuted.
4. **Attach experiments**: for each hypothesis, one or more candidate experiments with an
   expected gain and confidence (high/medium/low), and `derived_from` linking into the tree.
5. **Rank** by expected information / cost, cheapest high-signal first.
6. **Write** `experiments/hypothesis-plan.md` using
   `@references/domain-templates/data-science/templates/hypothesis-plan.md`.

## Stop condition

Present the ranked plan and STOP. The user marks which experiments to `Run`; only then does
`/new-experiment` scaffold them. Never auto-scaffold or auto-run from this skill.

## Good vs bad hypotheses

- Good: "Per-virus models beat one global model on viruses with n<500." (falsifiable, scoped)
- Bad: "Improve the model." / "Tune more." (not falsifiable)
