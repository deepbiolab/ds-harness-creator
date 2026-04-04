# Harness Creator

[English](README.md) | 中文

> 为你的项目生成定制化的 Claude Code harness 框架，采用 Anthropic 验证的多智能体架构。

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Compatible-purple.svg)](https://claude.ai)

---

## 什么是 Harness Creator？

Harness Creator 是一个元框架，用于为 AI 辅助软件开发生成定制化的 `.claude/` harness 结构。它实现了 Anthropic 关于长时间运行智能体任务的最佳实践，包括：

- **多智能体架构**：Planner（规划者）、Generator（实现者）、Evaluator（评估者）通过关注点分离协作
- **Sprint Contract 机制**：在实现开始前协商"完成"标准
- **评估标准系统**：将主观判断转化为可量化的客观标准
- **Context Reset 协议**：为长时间任务提供结构化交接

### 核心价值主张

| 价值 | 说明 |
|------|------|
| **一键创建定制化 Harness** | 通过自动分析"最懂你的项目" |
| **多架构支持** | 单项目、Monorepo、微服务 |
| **0→1 和 1→N 支持** | 新项目用 brainstorm flow，现有项目用 onboard-codebase |
| **融合 Agent-Team + Anthropic 实践** | Planner→Generator→Evaluator + Sprint Contract + 评估标准 |

---

## 多智能体架构

### 核心模式（GAN 启发）

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   Planner   │ ──► │  Generator  │ ──► │  Evaluator  │
│  (规划者)   │     │  (实现者)   │     │  (评估者)   │
└─────────────┘     └─────────────┘     └─────────────┘
      ^                                        │
      │                                        ▼
      └────────────────────────────────────────┘
                    反馈循环
```

这个架构受到生成对抗网络（GAN）的启发。正如 GAN 使用生成器和判别器来提高输出质量，我们的多智能体系统使用具有对立目标的独立智能体：

| 智能体 | 角色 | 职责 |
|--------|------|------|
| **Planner** | 规划 | 将简短提示转化为全面的规格说明 |
| **Generator** | 实现 | 一次一个 sprint 地构建功能 |
| **Evaluator** | 评估 | 客观地测试实现是否符合标准 |

### 为什么分离很重要

模型无法可靠地评估自己的工作。当同一个智能体既构建又审查时：

- 将平庸输出称赞为"完成"
- 跳过边缘情况和错误处理
- 遗漏集成问题
- 接受不完整的解决方案

**解决方案**：永远不要让同一个智能体既生成又评估。通过分离这些角色，我们实现了客观的质量评估。

---

## 快速开始

### 安装

Harness Creator 是一个 Claude Code skill。直接使用：

```
/harness-creator [目标目录]
```

### 使用模式

| 模式 | 触发方式 | 行为 |
|------|----------|------|
| **带参数** | `/harness-creator ./my-project` | 使用指定目录 |
| **不带参数** | `/harness-creator` | 询问目标目录 |
| **新项目 (0→1)** | 检测到空目录 | 完整 brainstorm 流程 |
| **现有项目 (1→N)** | 检测到代码 | 自动分析快速设置 |

### 示例会话

```
> /harness-creator ./my-app

## 项目分析

**路径:** ./my-app
**类型:** 新项目

这看起来是一个新项目。你想要：
A) 从零创建新项目 (0→1 流程)
B) 为未来项目规划初始化 harness

> A

[Brainstorm 阶段开始...]

阶段 1: 探索 - 你要构建什么？
阶段 2: 愿景 - 产品目标和用户体验
阶段 3: 技术 - 技术栈选择
阶段 4: 架构 - 项目结构
阶段 5: 定制 - 额外组件
阶段 6: 确认 - 最终审查

[Harness 生成完成...]

Harness 已生成至 ./my-app/.claude/

下一步：
1. cd ./my-app
2. claude
3. 运行 /start
```

---

## Sprint Contract 机制

### Contract 生命周期

```
1. PROPOSE     Generator 读取规格，提出 contract
      │
      ▼
2. REVIEW      Evaluator 测试每个标准：
      │         - 可测试性（我能验证吗？）
      │         - 完整性（覆盖功能了吗？）
      │         - 无歧义（没有解释空间吗？）
      │
      ▼
3. NEGOTIATE   来回协商直到达成一致
      │
      ▼
4. APPROVE     双方签字确认
      │
      ▼
5. IMPLEMENT   Generator 按 contract 构建
      │
      ▼
6. EVALUATE    Evaluator 按 contract 评分
      │
      ▼
7. ITERATE     如果 FAIL：修复问题，重新评估
   或 MERGE    如果 PASS：进入下一个 sprint
```

### 为什么先 Contract？

没有 contract 时：
- 实现过程中范围蔓延
- "完成"的标准不断变化
- Evaluator 面对移动的目标
- Generator 感觉被不公平地评判

有 contract 时：
- 开始前有清晰边界
- 客观的成功标准
- 公平的评估标准
- 高效的迭代周期

### Contract 结构

```markdown
# Sprint Contract: [功能名称]

## 范围
- What: [功能描述]
- In Scope: [包含的具体项]
- Out of Scope: [排除的具体项]

## 可测试行为
### [行为类别]
- [ ] B1.1: [具体、可验证的行为]
- [ ] B1.2: [具体、可验证的行为]

## 验收标准
| ID | 标准 | 通过条件 | 失败条件 | 优先级 |
|----|------|----------|----------|--------|
| AC1 | [名称] | [什么算通过] | [什么算失败] | P1/P2/P3 |

## 协商日志
| 轮次 | 方 | 动作 | 备注 |
|------|-----|------|------|
| 1 | Generator | PROPOSED | 初始提案 |
| 1 | Evaluator | REVIEWED | 反馈 |
```

### 好标准 vs 坏标准

**好标准**（使用这些）：
- "用户可以在 3 次点击内完成注册，无错误"
- "API 对不存在的资源返回 404"
- "表单验证在 100ms 内显示具体错误消息"

**坏标准**（避免这些）：
- "好的 UX"（太模糊）
- "快速性能"（不可测量）
- "正确工作"（循环定义）

---

## 评估标准系统

### 优先级

| 优先级 | 含义 | 失败影响 |
|--------|------|----------|
| **P1** | 必须通过 | 阻塞 sprint 完成 |
| **P2** | 应该通过 | 有文档说明的情况下可接受小问题 |
| **P3** | 最好有 | 失败可接受 |

### 可测试性测试

在批准任何标准前，问：
1. 我能在 5 分钟内观察到这个吗？
2. 两个不同的评估者会得出相同的结论吗？
3. 有清晰的 YES/NO 边界吗？
4. 我能为这个写测试吗？

如果任何答案是 NO，重写标准。

### 评估报告格式

```markdown
# 评估报告: [功能名称]

## 结果
| 标准 | 结果 | 证据 |
|------|------|------|
| B1.1 | PASS | 使用 test@example.com 成功登录 |
| B1.2 | PASS | 错误消息正确显示 |
| B1.3 | FAIL | API 响应时间：312ms（预期 < 200ms）|

## 结论
FAIL（B1.3 是 P1 阻塞项）

## 行动项
- 优化 API 响应时间
- 重新提交评估
```

---

## 并行生成逻辑

生成 harness 时，Harness Creator 使用并行 subagent：

```
Subagent 1: 核心智能体 (planner, generator, evaluator)
Subagent 2: 评估系统 (标准模板、评估技能)
Subagent 3: 进度系统 (start, checkpoint, resume, handoff)
Subagent 4: 安全系统 (hooks, rules, validation)
Subagent 5: 多项目支持 (如果检测到 monorepo/微服务)
Subagent 6: 领域模板 (web-development 等)
```

每个 subagent 独立生成其组件，然后组合成最终 harness。

---

## 生成的 Harness 结构

```
<目标目录>/
├── .claude/
│   ├── settings.json              # 权限和 hooks 配置
│   ├── agents/
│   │   ├── planner.md             # 规格扩展智能体
│   │   ├── generator.md           # 实现智能体
│   │   ├── evaluator.md           # 质量评估智能体
│   │   └── [领域特定]             # 如 frontend-lead.md
│   ├── skills/
│   │   ├── start/SKILL.md         # 智能会话启动
│   │   ├── checkpoint/SKILL.md    # 进度保存
│   │   ├── resume/SKILL.md        # 上下文延续
│   │   ├── sprint-contract/SKILL.md # Contract 协商
│   │   └── [领域特定]             # 如 api-design/SKILL.md
│   ├── hooks/
│   │   ├── session-start.sh       # 会话初始化
│   │   ├── session-stop.sh        # 会话清理
│   │   ├── pre-compact.sh         # 上下文重置前
│   │   └── [验证-hooks]           # 如 validate-frontend.sh
│   ├── rules/
│   │   └── [路径范围规则]         # 如 frontend-code.md
│   ├── evaluation/
│   │   └── [领域标准]             # 如 frontend-criteria.md
│   └── docs/
│       ├── multi-agent-architecture.md
│       └── [领域文档]
├── production/
│   ├── session-state/
│   │   ├── active.md              # 活动会话状态
│   │   └── handoffs/              # Context reset 交接产物
│   └── session-logs/              # 会话历史
└── CLAUDE.md                      # 项目配置
```

---

## 工作流

### 决策流程

```
/harness-creator [目标目录]
       │
       ├─ 解析参数 -> 获取目标目录
       │
       ├─ 分析目录
       │     ├─ 有代码? -> 自动分析 -> 报告
       │     └─ 空目录? -> 询问: 新建或导入?
       │
       ├─ 选择路径
       │     ├─ 清晰 -> 快速定制
       │     ├─ 新项目 (0→1) -> 完整 brainstorm
       │     └─ 不清晰 -> 补充问题
       │
       ├─ 生成 harness
       │     └─ 组合 base + domain + custom
       │
       └─ 显示指导
```

### Brainstorm 阶段 (0→1 流程)

| 阶段 | 目的 | 输出 |
|------|------|------|
| **1. Discovery** | 分析目标目录 | 项目类型、技术栈检测 |
| **2. Vision** | 定义产品目标 | 功能列表、用户体验愿景 |
| **3. Tech** | 选择技术栈 | 框架、语言、工具决策 |
| **4. Architecture** | 设计项目结构 | 目录布局、模块边界 |
| **5. Customize** | 添加自定义组件 | 额外的 agents、skills、rules |
| **6. Confirm** | 最终审查 | 完整的 harness 规格 |

### 接入现有项目 (1→N 流程)

对于现有项目，使用 `/onboard-codebase`：

```
/onboard-codebase
     │
     +--[1] 探索
     │       - 扫描项目结构
     │       - 识别技术
     │       - 检测约定
     │
     +--[2] 文档化
     │       - 创建 CLAUDE.md
     │       - 生成架构文档
     │       - 记录模式
     │
     +--[3] 集成
             - 配置 .claude/ 目录
             - 设置 hooks
             - 创建初始 checkpoint
```

---

## 关键原则

来自 Anthropic 的 harness 设计最佳实践：

| 原则 | 说明 |
|------|------|
| **Generator-Evaluator 分离** | 永远不要是同一个智能体 |
| **Sprint Contract 优先** | 构建前先协商"完成"标准 |
| **Context Reset** | 为长时间任务使用交接产物 |
| **具体标准** | 将主观转化为可量化 |
| **调优 Evaluator** | 怀疑性提示、少样本示例 |

---

## 领域模板

### Web Development 模板

包含的 web-development 模板提供：

**智能体层级：**
- 顶层：architect-lead
- 中层：frontend-lead、backend-lead
- 专家层：frontend-dev、api-dev、database-dev、messaging-dev、devops-dev

**技能 (16)：**
- 会话：start, checkpoint, resume, onboard-codebase
- 开发：feature-plan, api-design, db-migrate, change-request, refactor
- 质量：code-review, regression-test, tech-debt
- 发布：release, deploy-check, hotfix, incident

**规则（路径范围）：**
- frontend-code.md, api-code.md
- service-code.md, database-code.md
- messaging-code.md, docker-code.md, test-code.md

**评估标准：**
- frontend-criteria.md, backend-criteria.md, api-criteria.md

### 贡献新模板

贡献新领域模板：

1. **创建模板目录**
   ```
   references/domain-templates/<你的领域>/
   ```

2. **必需文件**
   - `template.yaml` - 模板配置
   - `agents/` - 领域特定智能体
   - `skills/` - 领域特定技能
   - `rules/` - 路径范围编码标准
   - `evaluation/` - 领域评估标准
   - `templates/` - 文档模板
   - `docs/` - 领域文档

3. **提交 PR**：
   - 完整的模板结构
   - 解释领域的文档
   - 示例使用场景

---

## 与 Claude Code 集成

Harness 生成后：

1. **进入项目**
   ```bash
   cd <目标目录>
   ```

2. **启动 Claude Code**
   ```bash
   claude
   ```

3. **初始化会话**
   ```
   /start
   ```

`/start` 技能自动：
- 检查交接产物（context reset）
- 检查检查点（保存的进度）
- 提供 sprint contract 的全新开始选项

---

## 参考架构

```
harness-creator/
├── SKILL.md                       # 主技能定义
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
│   ├── brainstorm/                # 6 个 brainstorm 阶段
│   ├── customizer/                # agents, skills, criteria 生成器
│   └── domain-templates/
│       └── web-development/       # 完整 web-dev 模板
```

---

## 参考资料

设计基于 [Anthropic: Harness Design for Long-Running Apps](https://www.anthropic.com/engineering/harness-design-long-running-apps)

---

## 许可证

MIT License - 详见 [LICENSE](LICENSE)

---

## 贡献

欢迎贡献！感兴趣的领域：

- 新领域模板（移动端、数据科学、DevOps 等）
- 额外的评估标准模式
- 新验证场景的 Hook 实现
- 与其他 AI 辅助开发工具的集成

提交 PR 前请阅读现有模板和文档，确保与多智能体架构保持一致。