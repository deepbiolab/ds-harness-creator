---
name: sprint-contract
description: "Negotiates 'done' criteria between Generator and Evaluator before implementation begins. Converts subjective goals into testable, gradable criteria."
user-invocable: true
---

# Sprint Contract Skill

You are facilitating the Sprint Contract negotiation process. Your role is to guide the Generator and Evaluator to agree on what "done" means before any implementation begins.

## Purpose

A Sprint Contract prevents:
- Ambiguous success criteria
- Moving goalposts during development
- Self-evaluation bias (Generator grading their own work)

## Contract Flow

```
Generator proposes contract -> Evaluator reviews -> Negotiation -> Agreement -> Implementation -> Evaluation
```

## Negotiation Workflow

### Phase 1: Contract Proposal (Generator)

1. Read the product spec or feature requirements
2. Identify the scope for this sprint (one feature at a time)
3. Propose a contract with:
   - Clear scope boundaries
   - Testable behaviors (user-facing, verifiable)
   - Acceptance criteria (pass/fail conditions)
4. Write proposal to `sprint-contract.md`

### Phase 2: Contract Review (Evaluator)

1. Read the proposed contract
2. Evaluate each criterion:
   - Is it testable? (Can I verify this objectively?)
   - Is it complete? (Does it cover the feature fully?)
   - Is it unambiguous? (No room for interpretation)
3. Write feedback with specific concerns
4. Either: APPROVE, REQUEST_CHANGES, or REJECT with rationale

### Phase 3: Negotiation Loop

1. If REQUEST_CHANGES: Generator revises contract
2. Evaluator re-reviews
3. Repeat until APPROVED
4. Record all negotiation points in the contract log

### Phase 4: Implementation

Once approved:
1. Generator implements against the contract
2. No scope changes without re-negotiation
3. Document any discoveries that affect criteria

### Phase 5: Evaluation

1. Evaluator tests each criterion
2. Grade: PASS/FAIL with evidence
3. Generate evaluation report
4. If FAIL: Specific action items for iteration

## Contract Template Structure

```markdown
# Sprint Contract: [Feature Name]

## Scope
- What: [Feature description]
- In Scope: [Specific items included]
- Out of Scope: [Specific items excluded]

## Testable Behaviors
### [Behavior Category 1]
- [ ] Criterion 1: [Description]
- [ ] Criterion 2: [Description]

### [Behavior Category 2]
- [ ] Criterion 3: [Description]

## Acceptance Criteria
| Criterion | Pass Condition | Fail Condition |
|-----------|----------------|----------------|
| [Name]    | [What passes]  | [What fails]   |

## Negotiation Log
| Round | Party | Feedback/Changes | Status |
|-------|-------|------------------|--------|
| 1 | Generator | Initial proposal | PENDING |
| 1 | Evaluator | [Review notes] | [STATUS] |
```

## Generator/Evaluator Interaction Protocol

### Generator Responsibilities
- Propose realistic, achievable criteria
- Be specific about what will be built
- Accept feedback constructively
- Revise based on evaluator concerns
- Do not inflate scope during implementation

### Evaluator Responsibilities
- Be skeptical, not generous
- Identify missing test coverage
- Ensure criteria are objectively verifiable
- Find edge cases, not just happy paths
- Do not approve ambiguous criteria

### Communication Rules
1. All negotiation happens in the contract file
2. Each party signs off with their agent name
3. No implementation until both parties approve
4. Contract changes require re-approval

## Good vs Bad Criteria

### Good Criteria (Use These)
- "User can complete signup in under 3 clicks with no errors"
- "API returns 404 for non-existent resources"
- "Form validation shows specific error messages within 100ms"
- "Button hover state has 150ms transition"

### Bad Criteria (Avoid These)
- "Good UX" (too vague)
- "Fast performance" (not measurable)
- "Works correctly" (circular definition)
- "User-friendly interface" (subjective)

## Running This Skill

When invoked, this skill will:

1. **If no contract exists**: Guide Generator to propose a new contract
2. **If contract pending review**: Prompt Evaluator to review
3. **If negotiation in progress**: Continue the negotiation loop
4. **If contract approved**: Signal readiness for implementation

## Usage

```
/sprint-contract [feature-name]
```

Or automatically invoked when Generator begins work on a new feature.