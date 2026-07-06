#!/bin/bash
# Test: DS Experiment Harness structure
# Validates that every file referenced by the data-science template.yaml exists on disk,
# that the six agents/skills are present, and that no web/game domain references remain.
# Portable: resolves the repo root relative to this script (no hardcoded paths).
set -u

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DS="$ROOT/references/domain-templates/data-science"
FAIL=0

pass() { echo "PASS: $1"; }
fail() { echo "FAIL: $1"; FAIL=1; }

echo "Running test: DS Experiment Harness structure"
echo "Repo root: $ROOT"

# 1. Six agents exist
for a in hypothesis-planner coding-agent runner evaluator reviewer knowledge; do
  [ -f "$DS/agents/$a.md" ] && pass "agent $a" || fail "missing agent $a"
done

# 2. Six experiment skills exist
for s in hypothesis new-experiment run-experiment evaluate-experiment review-experiment knowledge-update; do
  [ -f "$DS/skills/$s/SKILL.md" ] && pass "skill $s" || fail "missing skill $s"
done

# 3. Rules, evaluation, templates, docs exist
for f in \
  rules/experiment-code.md rules/data-code.md rules/notebook-code.md \
  evaluation/model-criteria.md evaluation/pipeline-criteria.md evaluation/experiment-validity-criteria.md \
  templates/experiment.yaml templates/experiment-report.md templates/review-checklist.md \
  templates/leaderboard.md templates/experiment-lineage.md templates/hypothesis-plan.md templates/knowledge-entry.md \
  docs/experiment-harness.md docs/oss-references.md docs/rollout.md ; do
  [ -f "$DS/$f" ] && pass "$f" || fail "missing $f"
done

# 4. Every ./relative source/file referenced in template.yaml resolves
echo "=== Resolving template.yaml references ==="
REFS=$(grep -oE '(source|file):[[:space:]]*\./[^[:space:]]+' "$DS/template.yaml" | sed -E 's/.*:[[:space:]]*//')
for r in $REFS; do
  if [ -f "$DS/$r" ]; then pass "ref $r"; else fail "dangling ref $r"; fi
done
# base progress skills referenced with ../../ prefix
BASEREFS=$(grep -oE 'source:[[:space:]]*\.\./\.\./[^[:space:]]+' "$DS/template.yaml" | sed -E 's/.*:[[:space:]]*//')
for r in $BASEREFS; do
  if [ -f "$DS/$r" ]; then pass "base ref $r"; else fail "dangling base ref $r"; fi
done

# 5. No web/game domain templates remain
for d in web-development game-development; do
  [ -d "$ROOT/references/domain-templates/$d" ] && fail "$d template still present" || pass "$d removed"
done
[ -d "$ROOT/references/base/multi-project" ] && fail "multi-project still present" || pass "multi-project removed"

# 6. No lingering web/game specialist references in shipped docs/skill
if grep -rEli 'gameplay-dev|frontend-dev|game-development|web-development' \
     "$ROOT/SKILL.md" "$ROOT/README.md" "$ROOT/README_CN.md" "$DS" >/dev/null 2>&1; then
  fail "web/game references remain in SKILL/README/data-science"
else
  pass "no web/game references in SKILL/README/data-science"
fi

echo "========================================"
if [ "$FAIL" -eq 0 ]; then
  echo "PASS: DS Experiment Harness structure OK"
else
  echo "FAIL: DS Experiment Harness structure has issues"
fi
echo "========================================"
exit $FAIL
