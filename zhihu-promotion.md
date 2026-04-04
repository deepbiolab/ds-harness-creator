# Anthropic Harness 架构实战：一键部署到你的 Claude Code 项目

> GAN 启发的多智能体协作，让 AI 不再"自欺欺人"

---

## 一句话介绍

**harness-creator** 是一个 Claude Code skill，一条命令就能为你的项目生成完整的 `.claude/` harness 框架，包含 Anthropic 官方推荐的多智能体协作架构。

---

## 一条命令，生成什么？

### 安装

```bash
npx skills add https://github.com/fanlw0816/harness-creator --skill harness-creator
```

### 使用

```
/harness-creator ./my-project
```

### 生成的结构

```
my-project/.claude/
├── settings.json              # 权限和 hooks 配置
├── agents/                    # 8 个专业智能体
│   ├── planner.md             # 规划者 - 扩展需求规格
│   ├── generator.md           # 实现者 - 按 contract 写代码
│   ├── evaluator.md           # 评估者 - 严格把关质量
│   ├── architect-lead.md      # 架构师 - 技术决策
│   ├── frontend-lead.md       # 前端负责人
│   ├── backend-lead.md        # 后端负责人
│   └── ...
├── skills/                    # 16 个工作流技能
│   ├── start/SKILL.md         # 智能会话启动
│   ├── sprint-contract/SKILL.md # Contract 协商
│   ├── checkpoint/SKILL.md    # 进度保存
│   └── ...
├── hooks/                     # 自动验证
│   ├── validate-commit.sh     # 提交验证
│   ├── secret-detection.sh    # 密钥检测
│   └── ...
├── rules/                     # 编码规范
│   ├── frontend-code.md
│   ├── api-code.md
│   └── ...
└── evaluation/                # 评估标准
    ├── frontend-criteria.md
    └── ...
```

**一条命令，你的项目就有了完整的 AI 辅助开发基础设施。**

---

## 为什么需要 Harness？

你可能遇到过这样的场景：

> AI 说"功能已完成"，你一跑发现：
> - 🔴 边缘情况没处理
> - 🔴 密钥明文提交
> - 🔴 错误提示暴露内部信息

**根本原因：AI 无法客观评估自己的工作。**

Anthropic 的研究发现，当同一个模型既生成代码又评估代码时：

| 问题 | 表现 |
|------|------|
| 自我称赞 | 把平庸输出称作"完成" |
| 跳过边界 | 忽略错误处理、边缘情况 |
| 接受不完整 | 缺少测试、文档、安全检查 |
| 合理化 | 为偷懒找借口 |

**解决方案：让不同的智能体做不同的事。**

---

## 核心架构：GAN 启发的多智能体协作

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

| 智能体 | 角色 | 目标 |
|--------|------|------|
| **Planner** | 规划者 | 把简短需求扩展成完整规格 |
| **Generator** | 实现者 | 想快速完成，可能偷懒 |
| **Evaluator** | 评估者 | 挑毛病，找问题，严格把关 |

**关键洞察**：Generator 和 Evaluator 有**对立的目标**，就像 GAN 的生成器和判别器。对抗产生更好的输出。

---

## Sprint Contract：先说清楚"完成"是什么

传统开发的问题：

```
你：帮我写个登录功能
AI：写完了！
你：密码没加密？
AI：哦，我补...
你：验证码呢？
AI：抱歉，再加...
```

范围不断蔓延，"完成"的标准一直在变。

**Sprint Contract 的做法：先协商，再实现。**

```
Generator：我提议这个 Contract：
  - 邮箱+密码登录
  - bcrypt 加密
  - 错误提示具体
  - 排除：OAuth、密码找回

Evaluator：评审：
  ✅ 可测试
  ✅ 完整
  ⚠️ 缺少密码强度验证

Generator：接受，补充

Evaluator：Contract 通过 ✅
```

| 没有 Contract | 有 Contract |
|---------------|-------------|
| 范围蔓延 | 边界清晰 |
| "完成"模糊 | 标准明确 |
| 评估不公平 | 客观可测量 |

---

## 评估标准：从主观到可量化

**坏标准**（无法判断）：
- "好的 UX"
- "快速的性能"
- "代码整洁"

**好标准**（可以验证）：

| 坏标准 | 好标准 |
|--------|--------|
| "好的 UX" | "用户可以在 3 次点击内完成注册" |
| "快速的性能" | "API 响应时间 < 200ms" |
| "代码整洁" | "函数长度 < 50 行" |

### 可测试性测试

每个标准必须能回答这 4 个问题：

1. 能在 5 分钟内观察到吗？
2. 两个人会得出相同结论吗？
3. 有 YES/NO 边界吗？
4. 能写自动化测试吗？

**任何答案是 NO，标准就必须重写。**

---

## Context Reset：长时间任务的救星

AI 会话有上下文限制，传统方案是压缩，但会丢失细节。

**Anthropic 的创新：Context Reset**

```
Session 1 (Generator)          Session 2 (Evaluator)
    │                                  │
    └─ 创建 Handoff Artifact ──────────►
       - 完成了什么                    │
       - 下一步做什么                  │
       - 关键决策                      │
                                      ▼
                               全新上下文，客观评估
                               没有"构建"的心理包袱
```

---

## 实际效果

| 场景 | 传统 AI | Harness 架构 |
|------|---------|-------------|
| 功能完整性 | 遗漏边缘情况 | Contract 明确，Evaluator 检查 |
| 代码质量 | "能跑就行" | 有客观评估标准 |
| 安全问题 | 经常忽略 | Hook 自动检测密钥 |
| 迭代效率 | 来回修改 | Contract 约束 |
| 长期任务 | 上下文溢出 | Context Reset 交接 |

---

## 快速上手

### 1. 安装

```bash
npx skills add https://github.com/fanlw0816/harness-creator --skill harness-creator
```

### 2. 生成 harness

```bash
cd your-project
claude
```

```
/harness-creator .
```

### 3. 开始使用

```
/start
```

`/start` 会：
- 检查是否有保存的进度
- 检查是否有 handoff artifact
- 或开始新的 sprint contract 流程

---

## 支持的场景

| 场景 | 支持 |
|------|------|
| 单项目 | ✅ |
| Monorepo | ✅ |
| 微服务 | ✅ |
| 新项目 (0→1) | ✅ Brainstorm 流程 |
| 现有项目 (1→N) | ✅ 自动分析接入 |

---

## 核心价值

| 价值 | 说明 |
|------|------|
| **一键部署** | 一条命令获得完整框架 |
| **GAN 启发架构** | Generator vs Evaluator 对抗 |
| **Sprint Contract** | 先定义"完成"，再写代码 |
| **客观评估** | 主观判断 → 可量化指标 |
| **Context Reset** | 支持长时间任务 |
| **安全 Hooks** | 自动检测密钥泄露 |

---

## 参考资料

- [Anthropic: Harness Design for Long-Running Apps](https://www.anthropic.com/engineering/harness-design-long-running-apps) - 核心思想来源
- [GitHub: harness-creator](https://github.com/fanlw0816/harness-creator) - 开源项目

---

## 总结

**Claude Code 的正确打开方式：**

1. 用 `harness-creator` 一键生成框架
2. 让 Planner 想清楚
3. 让 Generator 做出来
4. 让 Evaluator 把好关

这就是 Anthropic 工程师的工作方式，现在一键部署到你的项目里。

---

**有帮助？点赞收藏，GitHub Star ⭐**

**有问题？评论区讨论！**