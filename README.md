# Harness Creator

English | [中文](README_CN.md)

> Generate a customized Claude Code harness framework for your project with Anthropic's proven multi-agent architecture.

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Compatible-purple.svg)](https://claude.ai)

---

## What is Harness Creator?

Harness Creator is a meta-framework that generates customized `.claude/` harness structures for AI-assisted software development. It implements Anthropic's best practices for long-running agent tasks, including:

- **Multi-Agent Architecture**: Planner, Generator, and Evaluator work together through separation of concerns
- **Sprint Contract Mechanism**: Negotiate "done" criteria before implementation begins
- **Evaluation Criteria System**: Convert subjective judgments to objective, gradable standards
- **Context Reset Protocol**: Structured handoffs for long-running tasks

### Key Value Propositions

1. **One-Click Customized Harness** - "Most understand your project" through auto-analysis
2. **Multiple Architecture Support** - Single project, Monorepo, Microservices
3. **0 to 1 and 1 to N Support** - Brainstorm flow for new projects, onboard-codebase for existing
4. **Agent-Team + Anthropic Practices Fusion** - Planner-Generator-Evaluator + Sprint Contract + Evaluation Criteria

---

## Multi-Agent Architecture

### The Core Pattern (GAN-Inspired)

```
+-------------+     +-------------+     +-------------+
|   Planner   | --> |  Generator  | --> |  Evaluator  |
|  (Plans)    |     | (Implements)|     |  (Grades)   |
+-------------+     +-------------+     +-------------+
      ^                                        |
      |                                        v
      +----------------------------------------+
                    Feedback Loop
```

This architecture is inspired by Generative Adversarial Networks (GANs). Just as GANs use a generator and discriminator to improve output quality, our multi-agent system uses separate agents with opposing objectives:

| Agent | Role | What It Does |
|-------|------|--------------|
| **Planner** | Plans | Transforms brief prompts into comprehensive specifications |
| **Generator** | Implements | Builds features one sprint at a time |
| **Evaluator** | Grades | Objectively tests implementation against criteria |

### Why Separation Matters

Models cannot reliably evaluate their own work. When a single agent both builds and reviews:

- Praises mediocre output as "complete"
- Skips edge cases and error handling
- Misses integration issues
- Accepts incomplete solutions

**The solution**: Never let the same agent generate and evaluate. By separating these roles, we enable objective quality assessment.

---

## Quick Start

### Installation

Harness Creator is a Claude Code skill. Use it directly:

```
/harness-creator [target-directory]
```

### Usage Modes

| Mode | Trigger | Behavior |
|------|---------|----------|
| **With argument** | `/harness-creator ./my-project` | Use specified directory |
| **Without argument** | `/harness-creator` | Ask for target directory |
| **New project (0-1)** | Empty directory detected | Full brainstorm flow |
| **Existing project (1-N)** | Code detected | Auto-analyze and quick setup |

### Example Session

```
> /harness-creator ./my-app

## Project Analysis

**Path:** ./my-app
**Type:** new

This appears to be a new project. Would you like to:
A) Create a new project from scratch (0-1 flow)
B) Initialize harness for future project planning

> A

[Brainstorm phases begin...]

Phase 1: Discovery - What are you building?
Phase 2: Vision - Product goals and user experience
Phase 3: Tech - Technology stack selection
Phase 4: Architecture - Project structure
Phase 5: Customize - Additional components
Phase 6: Confirm - Final review

[Harness generated...]

Harness generated at ./my-app/.claude/

Next steps:
1. cd ./my-app
2. claude
3. Run /start
```

---

## Sprint Contract Mechanism

### The Contract Lifecycle

```
1. PROPOSE     Generator reads spec, proposes contract
      |
      v
2. REVIEW      Evaluator tests each criterion for:
      |         - Testability (Can I verify this?)
      |         - Completeness (Does it cover the feature?)
      |         - Unambiguity (No room for interpretation?)
      |
      v
3. NEGOTIATE   Back-and-forth until agreement
      |
      v
4. APPROVE     Both parties sign off
      |
      v
5. IMPLEMENT   Generator builds to contract
      |
      v
6. EVALUATE    Evaluator grades against contract
      |
      v
7. ITERATE     If FAIL: fix issues, re-evaluate
   or MERGE    If PASS: proceed to next sprint
```

### Why Contract First?

Without a contract:
- Scope creeps during implementation
- "Done" keeps moving
- Evaluator has moving targets
- Generator feels unfairly judged

With a contract:
- Clear boundaries before starting
- Objective success criteria
- Fair evaluation standards
- Efficient iteration cycles

### Contract Structure

```markdown
# Sprint Contract: [Feature Name]

## Scope
- What: [Feature description]
- In Scope: [Specific items included]
- Out of Scope: [Specific items excluded]

## Testable Behaviors
### [Behavior Category]
- [ ] B1.1: [Specific, verifiable behavior]
- [ ] B1.2: [Specific, verifiable behavior]

## Acceptance Criteria
| ID | Criterion | Pass Condition | Fail Condition | Priority |
|----|-----------|----------------|----------------|----------|
| AC1 | [Name] | [What passes] | [What fails] | P1/P2/P3 |

## Negotiation Log
| Round | Party | Action | Notes |
|-------|-------|--------|-------|
| 1 | Generator | PROPOSED | Initial proposal |
| 1 | Evaluator | REVIEWED | Feedback |
```

### Good vs Bad Criteria

**Good Criteria** (Use these):
- "User can complete signup in under 3 clicks with no errors"
- "API returns 404 for non-existent resources"
- "Form validation shows specific error messages within 100ms"

**Bad Criteria** (Avoid these):
- "Good UX" (too vague)
- "Fast performance" (not measurable)
- "Works correctly" (circular definition)

---

## Evaluation Criteria System

### Priority Levels

| Priority | Meaning | Failure Impact |
|----------|---------|----------------|
| **P1** | Must pass | Blocks sprint completion |
| **P2** | Should pass | Minor issues acceptable with documented reason |
| **P3** | Nice to have | Failure acceptable |

### The Testability Test

Before approving any criterion, ask:
1. Can I observe this in under 5 minutes?
2. Would two different evaluators reach the same conclusion?
3. Is there a clear YES/NO boundary?
4. Can I write a test for this?

If any answer is NO, rewrite the criterion.

### Evaluation Report Format

```markdown
# Evaluation Report: [Feature Name]

## Results
| Criterion | Result | Evidence |
|-----------|--------|----------|
| B1.1 | PASS | Logged in successfully with test@example.com |
| B1.2 | PASS | Error message displayed correctly |
| B1.3 | FAIL | API response time: 312ms (expected < 200ms) |

## Verdict
FAIL (B1.3 is P1 blocker)

## Action Items
- Optimize API response time
- Re-submit for evaluation
```

---

## Parallel Generation Logic

When generating a harness, Harness Creator uses parallel subagents:

```
Subagent 1: Core agents (planner, generator, evaluator)
Subagent 2: Evaluation system (criteria templates, evaluation skills)
Subagent 3: Progress system (start, checkpoint, resume, handoff)
Subagent 4: Safety system (hooks, rules, validation)
Subagent 5: Multi-project support (if monorepo/microservices detected)
Subagent 6: Domain templates (web-development, etc.)
```

Each subagent generates its component independently, then results are combined into the final harness.

---

## Generated Harness Structure

```
<target-dir>/
├── .claude/
│   ├── settings.json              # Permissions and hooks configuration
│   ├── agents/
│   │   ├── planner.md             # Specification expansion agent
│   │   ├── generator.md           # Implementation agent
│   │   ├── evaluator.md           # Quality assessment agent
│   │   └── [domain-specific]      # e.g., frontend-lead.md
│   ├── skills/
│   │   ├── start/SKILL.md         # Smart session onboarding
│   │   ├── checkpoint/SKILL.md    # Progress saving
│   │   ├── resume/SKILL.md        # Context continuation
│   │   ├── sprint-contract/SKILL.md # Contract negotiation
│   │   └── [domain-specific]      # e.g., api-design/SKILL.md
│   ├── hooks/
│   │   ├── session-start.sh       # Session initialization
│   │   ├── session-stop.sh        # Session cleanup
│   │   ├── pre-compact.sh         # Pre-context reset
│   │   └── [validation-hooks]     # e.g., validate-frontend.sh
│   ├── rules/
│   │   └── [path-scoped-rules]    # e.g., frontend-code.md
│   ├── evaluation/
│   │   └── [domain-criteria]      # e.g., frontend-criteria.md
│   └── docs/
│       ├── multi-agent-architecture.md
│       └── [domain-docs]
├── production/
│   ├── session-state/
│   │   ├── active.md              # Active session state
│   │   └── handoffs/              # Context reset artifacts
│   └── session-logs/              # Session history
└── CLAUDE.md                      # Project configuration
```

---

## Workflow

### Decision Flow

```
/harness-creator [target-dir]
       │
       ├─ Parse arguments -> Get target directory
       │
       ├─ Analyze directory
       │     ├─ Has code? -> Auto-analyze -> Report
       │     └─ Empty? -> Ask: New or import?
       │
       ├─ Select path
       │     ├─ Clear -> Quick customization
       │     ├─ New (0-1) -> Full brainstorm
       │     └─ Unclear -> Supplementary questions
       │
       ├─ Generate harness
       │     └─ Combine base + domain + custom
       │
       └─ Show guidance
```

### Brainstorm Phases (0-1 Flow)

| Phase | Purpose | Output |
|-------|---------|--------|
| **1. Discovery** | Analyze target directory | Project type, tech stack detection |
| **2. Vision** | Define product goals | Feature list, user experience vision |
| **3. Tech** | Select technology stack | Framework, language, tools decisions |
| **4. Architecture** | Design project structure | Directory layout, module boundaries |
| **5. Customize** | Add custom components | Additional agents, skills, rules |
| **6. Confirm** | Final review | Complete harness specification |

### Onboard Existing Project (1-N Flow)

For existing projects, use `/onboard-codebase`:

```
/onboard-codebase
     |
     +--[1] Discovery
     |       - Scan project structure
     |       - Identify technologies
     |       - Detect conventions
     |
     +--[2] Documentation
     |       - Create CLAUDE.md
     |       - Generate architecture docs
     |       - Document patterns
     |
     +--[3] Integration
             - Configure .claude/ directory
             - Set up hooks
             - Create initial checkpoint
```

---

## Key Principles

From Anthropic's harness design best practices:

1. **Generator-Evaluator Separation**: Never the same agent
2. **Sprint Contract First**: Negotiate "done" before building
3. **Context Reset**: Use handoff artifacts for long tasks
4. **Concrete Criteria**: Convert subjective to gradable
5. **Tune the Evaluator**: Skeptical prompting, few-shot examples

---

## Domain Templates

### Web Development Template

The included web-development template provides:

**Agent Hierarchy:**
- Top Tier: architect-lead
- Mid Tier: frontend-lead, backend-lead
- Specialist Tier: frontend-dev, api-dev, database-dev, devops-dev

**Skills:**
- feature-plan, api-design, change-request
- refactor, code-review, regression-test
- release, deploy-check, hotfix

**Rules (Path-Scoped):**
- frontend-code.md, api-code.md
- service-code.md, database-code.md
- test-code.md, docker-code.md

**Evaluation Criteria:**
- frontend-criteria.md, backend-criteria.md, api-criteria.md

### Contributing New Templates

To contribute a new domain template:

1. **Create Template Directory**
   ```
   references/domain-templates/<your-domain>/
   ```

2. **Required Files**
   - `template.yaml` - Template configuration
   - `agents/` - Domain-specific agents
   - `skills/` - Domain-specific skills
   - `rules/` - Path-scoped coding standards
   - `evaluation/` - Domain evaluation criteria
   - `templates/` - Document templates
   - `docs/` - Domain documentation

3. **Template.yaml Structure**
   ```yaml
   template:
     name: <your-domain>
     version: 1.0.0
     description: "<domain description>"

     tech_stack:
       # Define your technology stack

     hierarchy:
       # Define agent tiers

     skills:
       # List available skills

     rules:
       # Define path-scoped rules

     evaluation:
       # Define evaluation criteria
   ```

4. **Submit PR** with:
   - Complete template structure
   - Documentation explaining the domain
   - Example usage scenarios

---

## Reference Architecture

```
harness-creator/
├── SKILL.md                       # Main skill definition
├── references/
│   ├── base/
│   │   ├── core/
│   │   │   ├── agents/            # planner, generator, evaluator
│   │   │   ├── skills/            # sprint-contract
│   │   │   ├── templates/         # sprint-contract, evaluation-report
│   │   │   └── docs/              # multi-agent-architecture
│   │   ├── progress/
│   │   │   ├── skills/            # start, checkpoint, resume, onboard-codebase
│   │   │   ├── templates/         # handoff-artifact, checkpoint, active-session
│   │   │   ├── hooks/             # session-start, session-stop, pre-compact
│   │   │   └── docs/              # context-management
│   │   ├── evaluator/
│   │   │   ├── skills/            # evaluate-feature, evaluate-code, evaluate-design
│   │   │   ├── templates/         # evaluation-criteria, bug-report
│   │   │   └── docs/              # evaluation-standards
│   │   ├── safety/
│   │   │   ├── hooks/             # secret-detection, validate-commit, validate-push
│   │   │   ├── rules/             # no-secrets
│   │   │   └── docs/              # safety-standards
│   │   ├── multi-project/
│   │   │   ├── agents/            # service-coordinator, api-gateway-manager
│   │   │   ├── skills/            # cross-service-plan, api-contract-sync
│   │   │   ├── templates/         # service-boundaries, api-contract, service-registry
│   │   │   └── docs/              # multi-project-coordination
│   │   └── settings/              # settings.base.json
│   ├── brainstorm/                # 6 brainstorm phases
│   ├── customizer/                # generators for agents, skills, criteria
│   └── domain-templates/
│       └── web-development/       # Complete web-dev template
```

---

## Integration with Claude Code

After harness generation:

1. **Navigate to project**
   ```bash
   cd <target-dir>
   ```

2. **Start Claude Code**
   ```bash
   claude
   ```

3. **Initialize session**
   ```
   /start
   ```

The `/start` skill automatically:
- Checks for handoff artifacts (context reset)
- Checks for checkpoints (saved progress)
- Offers fresh start with sprint contract

---

## Reference

Design based on [Anthropic: Harness Design for Long-Running Apps](https://www.anthropic.com/engineering/harness-design-long-running-apps)

---

## License

MIT License - See [LICENSE](LICENSE) for details.

---

## Contributing

Contributions welcome! Areas of interest:

- New domain templates (mobile, data science, DevOps, etc.)
- Additional evaluation criteria patterns
- Hook implementations for new validation scenarios
- Integration with other AI-assisted development tools

Please read the existing templates and documentation before submitting PRs to ensure consistency with the multi-agent architecture.