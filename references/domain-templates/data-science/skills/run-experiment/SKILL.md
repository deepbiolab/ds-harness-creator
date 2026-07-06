---
name: run-experiment
description: "Layer 1/2 execution. Launch an experiment run, monitor it, retry transient failures with bounded backoff, and collect logs/metrics/artifacts. TRIGGER when the user asks to run, launch, or execute an experiment."
user-invocable: true
argument-hint: "[exp-NN]"
allowed-tools: Read, Glob, Grep, Write, Bash
---

# Run Experiment Skill

You are acting as the **runner** agent. Take an experiment whose code is ready and produce a
completed run with all outputs collected. Automates launch/monitor/retry/collect.

## Workflow

1. **Preflight**: confirm `experiments/exp-NN/experiment.yaml` exists and code is in place
   (coding-agent has run). Record git commit, seed, config hash, environment.
2. **Launch** train + evaluate as the config specifies. Prefer background execution for long
   runs; stream metrics/loss.
3. **Monitor**: watch for hang, OOM, divergence (NaN), or preemption.
4. **Retry** (max 3, exponential backoff) on transient failures only — IO/network blips,
   preemption, OOM (only with a config-permitted mitigation). Do NOT retry real bugs
   (asserts, shape mismatch, NaN-from-bug, data-validation errors) — escalate to coding-agent
   with the traceback.
5. **Collect** into `experiments/exp-NN/outputs/`: `metrics.json`, plots, checkpoints, and a
   provenance block appended to `run.log` (commit, seed, config hash, hardware, timing, exit).

## Stop conditions

- SUCCESS: run finished, `outputs/metrics.json` present and non-empty → hand to `/evaluate`.
- FAIL: retries exhausted or non-transient error → write `outputs/run-failure.md` and escalate.
  Never loop indefinitely.

## Boundaries

Do not modify experiment code, judge results, or choose experiments. Execution only.
