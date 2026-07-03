# DS Harness Creator（数据科学实验 Harness 生成器）

[English](README.md) | 中文

> 为你的数据科学 / ML 项目生成一套**实验驱动的 Experiment Harness**（`.claude/`）——一个四层
> 的 agent 框架。它的核心资产是**实验知识**，验证器是**科学有效性审查**，而不是测试套件。

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Compatible-purple.svg)](https://claude.ai)

---

## 为什么数据科学需要一套不同的 Harness？

Andrew Ng 的三层嵌套循环（agentic coding · developer feedback · external feedback）源自
**软件工程**：目标是*代码正确*，廉价可信的验证器是**测试套件**。而数据科学的目标不同——是
*知识发现 + 模型性能 + 可靠的实验结论*。真正的瓶颈不是写代码，而是**验证假设**；验证器也不是
“测试通过”——一个漂亮的指标可能是幻觉（数据泄漏、幸运随机种子、错误的交叉验证）。

因此本 Harness 把三层重塑为**四层**，并把验证器换成**科学审查**（泄漏 / CV 设计 / 置信区间 /
种子稳定性）。核心资产从*代码*转向*实验知识*。

---

## 四层结构

```
业务目标 (Business Goal)
   │
   ▼
假设循环 Hypothesis Loop（天）    ← 人与 agent 协作；agent 只提议，人批准跑哪些实验
   │
   ▼
实验循环 Experiment Loop（小时）  ← 对已批准的实验自动执行；由有效性审查把关
   │
   ▼
编码循环 Agent Coding Loop（分钟）← 完全自动（写 → 跑 → 修 → 出指标）
   │
   ▼
知识循环 Knowledge Loop（周）     ← 实验谱系 DAG + 经验沉淀；反哺假设循环的记忆
```

| 层 | 节奏 | 自主度 | 停止条件 |
|----|------|--------|----------|
| Agent Coding Loop | 分钟 | **自动** | 代码跑通并产出 `metrics.json`；或 N 次重试耗尽 → 上报 |
| Experiment Loop | 小时 | **批准后自动** | 已评估**且** Reviewer 判定 VALID / VALID_WITH_CAVEATS |
| Hypothesis Loop | 天 | **人在环 (HITL)** | 人批准要跑的实验；假设被支持/证伪，或计划耗尽 |
| Knowledge Loop | 周 | **人工策展** | 持续进行；高置信结论经人签署后晋升 |

---

## Agent 分工（6 个）

| Agent | 层 | 职责 |
|-------|----|------|
| `hypothesis-planner` | L3 | 错误分析 → 可证伪的候选假设排序 → 实验计划（只提议） |
| `coding-agent` | L1 | 实现一个已批准的实验；按需 spawn 领域 specialist |
| `runner` | L1/L2 | 启动 / 监控 / 重试 / 收集产物——无需手动 SSH |
| `evaluator` | L2 | 指标、统计对比（相对 baseline 的 Δ、置信区间）、错误分析、报告 |
| `reviewer` | L2 | **有效性关卡**——泄漏 / CV / 置信区间 / 种子 / 指标 → VALID 或 INVALID |
| `knowledge` | L4 | 实验谱系 DAG + 经验知识库 |

由 `coding-agent` 派生的 specialist：`data-engineer`、`ml-engineer`、`data-analyst`。

**为什么要分离：** 模型无法可靠地评判自己的产出——它会夸大平庸结果、跳过边界情况（在这里就是
泄漏、弱 CV、挑种子）。让 `coding-agent` 与 `evaluator` / `reviewer` 分离，才能让结果可信。
没有有效性判定，任何假设都不会被标记为“支持 (Supported)”。

---

## 核心产物（是知识，不只是代码）

- `experiments/exp-NN/experiment.yaml`——实验对象（假设、数据集、特征、模型、CV、指标、种子、
  `derived_from`）。
- `experiments/leaderboard.md`——**经可信度把关**的结果排行榜。
- `knowledge/lineage.md`——实验谱系 DAG（`derived_from` / `changed`）。
- `knowledge/kb.md`——经验沉淀（观察 → 效果 → 置信度 → 证据实验号）。

---

## 快速开始

```
/ds-harness-creator [目标目录]
```

### 一天的工作流

```
目标：把病毒清除模型的 Spearman 提升到 0.6

/hypothesis            → planner 提出 8 个候选实验（错误分析 + 预期收益）
你批准                 → exp-2、exp-5、exp-7
/new-experiment ×3     → 生成 experiment.yaml + 目录 + 排行榜条目
coding-agent + runner  → 跑到出指标
/evaluate-experiment   → 性能报告（相对 baseline 的 Δ、置信区间）
/review-experiment     → “exp-5 有 CV 泄漏” → INVALID；exp-2、exp-7 → VALID
/knowledge-update      → 更新谱系 DAG 与知识库
                         （下午：planner 读取更新后的知识库，再提 3 个实验……）
```

---

## Skills

`/hypothesis` · `/new-experiment` · `/run-experiment` · `/evaluate-experiment` ·
`/review-experiment` · `/knowledge-update`——外加 base 的 `start` / `checkpoint` / `resume`
用于长任务的上下文管理。

---

## 滚动上线顺序（分层落地）

在上层自动化之前，先把验证器立起来——见
`references/domain-templates/data-science/docs/rollout.md`。

1. **L1 编码循环**——今天用 Claude Code 就能跑；先落实可复现规则。
2. **L2 脚手架**——`experiment.yaml` + 排行榜 + `/new-experiment`、`/run-experiment`。
3. **先验证器**——Evaluator + **Reviewer** 关卡（基石；先赢得信任再谈更多自动化）。
4. **Runner 自动化**——无人值守的启动/监控/重试。
5. **L3 假设规划**——agent 提议，人批准。
6. **L4 知识 agent**——谱系 DAG + 经验沉淀。

---

## 可借鉴的开源项目

配置：**Hydra**；追踪/排行榜：**MLflow**、**Weights & Biases**、**Aim**；搜索：**Optuna**、
**Ray Tune**；数据/实验版本与谱系：**DVC**、**lakeFS**；流水线 DAG：**Metaflow**、**ZenML**、
**Kedro**、**Snakemake/Nextflow**（对生物工艺场景友好）。Harness 是围绕这些工具的**工作流**，
补上它们不提供的假设 / 审查 / 知识三层。映射见
`references/domain-templates/data-science/docs/oss-references.md`。

---

## 参考

- Andrew Ng，*The Batch*（2026-06-30）——构建软件的三层嵌套循环。
- [Anthropic：Harness Design for Long-Running Apps](https://www.anthropic.com/engineering/harness-design-long-running-apps)

## License

MIT License，详见 [LICENSE](LICENSE)。
