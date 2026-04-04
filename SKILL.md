---
name: harness-creator
description: "Generate customized .claude/ harness framework with multi-agent architecture (Planner→Generator→Evaluator). TRIGGER when user wants to set up AI-assisted development structure, create a new project harness, add structure to existing projects, or mentions 'harness', 'scaffold', 'framework setup'. Supports single/monorepo/microservices with sprint contracts, evaluation criteria, and context reset protocol."
argument-hint: "[target-directory]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, WebSearch
---

# Harness Creator

Generate a customized Claude Code harness framework for your project with Anthropic's proven multi-agent architecture.

## Quick Start

```
/harness-creator [target-dir]
```

- **With argument**: Use specified directory
- **Without argument**: Ask for target directory
- **New project (0→1)**: Full brainstorm flow
- **Existing project (1→N)**: Auto-analyze and quick setup

---

## Core Architecture

### Multi-Agent System (GAN-inspired)

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   Planner   │ ──► │  Generator  │ ──► │  Evaluator  │
│  (Plans)    │     │ (Implements)│     │  (Grades)   │
└─────────────┘     └─────────────┘     └─────────────┘
```

**Why separate agents?** Models cannot reliably evaluate their own work. They praise mediocre output and skip edge cases. Separation enables objective quality assessment.

### Key Components

| Component | Purpose |
|-----------|---------|
| **Sprint Contract** | Negotiate "done" criteria before implementation |
| **Evaluation Criteria** | Convert subjective judgments to gradable standards |
| **Context Reset** | Structured handoffs for long-running tasks |

---

## Workflow

### 1. Parse Arguments

- Validate target path
- Ask user if not provided:
  ```
  Where should I generate the harness?
  A) Current directory: .
  B) Specify path: [input]
  C) Create new project: [name]
  ```

### 2. Analyze Target Directory

**Auto-detect:**
- Project type: `package.json` → Node.js, `pyproject.toml` → Python
- Architecture: `services/` → microservices, `apps/` + `packages/` → monorepo
- Tech stack: Read dependencies from config files
- Module boundaries: Detect `src/`, `apps/`, `packages/`

**Generate analysis report** → User confirms or adjusts

### 3. Select Generation Path

| Condition | Path |
|-----------|------|
| Analysis clear + matches template | Quick customization |
| New project (0→1) | Full brainstorm |
| Analysis unclear | Supplementary questions |

### 4. Generate Harness (Parallel Execution)

**Use subagents to generate components in parallel for speed:**

```
User confirms generation
        │
        ├─► Subagent 1: Core agents (planner, generator, evaluator)
        │
        ├─► Subagent 2: Evaluation system (skills, templates, docs)
        │
        ├─► Subagent 3: Progress system (skills, hooks, templates)
        │
        ├─► Subagent 4: Safety system (hooks, rules, docs)
        │
        ├─► Subagent 5: Multi-project support (if monorepo/microservices)
        │
        ├─► Subagent 6: Domain templates (web-development or custom)
        │
        └─► Main thread: Integrate results + generate settings.json
```

**Combine components:**
1. **Required** (all projects): Core agents, progress system, safety
2. **Optional** (architecture-specific): Multi-project support
3. **Domain-specific**: Web-development template
4. **Custom**: User-specified additions

**Why parallel?** Sequential generation is slow. Parallel subagents reduce generation time significantly while maintaining quality through isolated contexts.

### 5. Post-Generation Guidance

```
✅ Harness generated at [target-dir]/.claude/

Next steps:
1. cd [target-dir]
2. claude
3. Run /start
```

---

## File References

**Core agents:**
- @references/base/core/agents/planner.md
- @references/base/core/agents/generator.md
- @references/base/core/agents/evaluator.md

**Sprint contract:**
- @references/base/core/skills/sprint-contract/SKILL.md
- @references/base/core/templates/sprint-contract.md

**Progress system:**
- @references/base/progress/skills/start/SKILL.md
- @references/base/progress/skills/checkpoint/SKILL.md
- @references/base/progress/skills/resume/SKILL.md
- @references/base/progress/templates/handoff-artifact.md

**Evaluation:**
- @references/base/evaluator/skills/evaluate-feature/SKILL.md
- @references/base/evaluator/templates/evaluation-criteria.md

**Brainstorm phases:**
- @references/brainstorm/phase-1-discovery.md
- @references/brainstorm/phase-2-vision.md
- @references/brainstorm/phase-3-tech.md
- @references/brainstorm/phase-4-architecture.md
- @references/brainstorm/phase-5-customize.md
- @references/brainstorm/phase-6-confirm.md

**Domain templates:**
- @references/domain-templates/web-development/template.yaml

**Customizer generators:**
- @references/customizer/agent-generator.md
- @references/customizer/skill-generator.md
- @references/customizer/criteria-generator.md

---

## Generated Harness Structure

```
<target-dir>/
├── .claude/
│   ├── settings.json
│   ├── agents/
│   │   ├── planner.md
│   │   ├── generator.md
│   │   ├── evaluator.md
│   │   └── [domain-specific]
│   ├── skills/
│   │   ├── start/SKILL.md
│   │   ├── checkpoint/SKILL.md
│   │   ├── resume/SKILL.md
│   │   ├── sprint-contract/SKILL.md
│   │   └── [domain-specific]
│   ├── hooks/
│   ├── rules/
│   ├── evaluation/
│   └── docs/
├── production/
│   ├── session-state/
│   │   ├── active.md
│   │   └── handoffs/
│   └── session-logs/
└── CLAUDE.md
```

---

## Decision Flow

```
/harness-creator [target-dir]
       │
       ├─ Parse arguments → Get target directory
       │
       ├─ Analyze directory
       │     ├─ Has code? → Auto-analyze → Report
       │     └─ Empty? → Ask: New or import?
       │
       ├─ Select path
       │     ├─ Clear → Quick customization
       │     ├─ New (0→1) → Full brainstorm
       │     └─ Unclear → Supplementary questions
       │
       ├─ Generate harness
       │     └─ Combine base + domain + custom
       │
       └─ Show guidance
```

---

## Key Principles (from Anthropic)

1. **Generator-Evaluator Separation**: Never the same agent
2. **Sprint Contract First**: Negotiate "done" before building
3. **Context Reset**: Use handoff artifacts for long tasks
4. **Concrete Criteria**: Convert subjective to gradable
5. **Tune the Evaluator**: Skeptical prompting, few-shot examples

---

## Reference

Design based on [Anthropic: Harness Design for Long-Running Apps](https://www.anthropic.com/engineering/harness-design-long-running-apps)