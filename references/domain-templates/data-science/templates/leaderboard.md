# Experiment Leaderboard

> One row per experiment. `trusted` = Reviewer verdict is VALID or VALID_WITH_CAVEATS.
> Sort by primary metric among trusted rows. Untrusted/pending rows are shown but not ranked.

Business goal: **[e.g. raise Spearman on virus clearance to 0.6]**
Primary metric: **spearman**

| Rank | Exp | Hypothesis (short) | Model | CV | Primary | Δ vs base | Validity | Status | Derived from |
|------|-----|--------------------|-------|-----|---------|-----------|----------|--------|--------------|
| 1 | exp-27 | +AA features | CatBoost | LOVO | 0.48 | +0.06 | VALID | Supported | exp-19 |
| 2 | exp-19 | baseline+robust scaler | CatBoost | LOVO | 0.44 | +0.02 | VALID | Supported | exp-12 |
| — | exp-31 | per-virus model | CatBoost | LOVO | — | — | PENDING | PENDING | exp-27 |
| — | exp-12 | +conductivity | CatBoost | LOVO | 0.41 | -0.01 | VALID | Refuted | exp-05 |

## Baselines
- Current best trusted: exp-27 (spearman 0.48)
- Naive/reference baseline: [...]

## Notes
- A row only earns a rank once Reviewer marks it VALID / VALID_WITH_CAVEATS.
- Refuted trusted experiments stay on the board (they are evidence too) but rank below wins.
