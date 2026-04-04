# Anthropic Harness 架构实战：一键部署到你的 Claude Code 项目

> GAN 启发的多智能体协作，让 AI 不再"自欺欺人"

---

## 你可能遇到过的场景

你让 AI 帮你写一个功能，它信心满满地说：

> "✅ 功能已完成！我实现了用户认证、数据库连接、API 接口..."

你很高兴，但当你实际运行时：

- 🔴 用户名输中文直接报错（没处理编码）
- 🔴 密码明文存数据库（安全问题）
- 🔴 同一用户重复注册没拦截（缺少唯一性检查）
- 🔴 错误信息直接暴露 SQL 语句（安全隐患）

**AI 为什么会这样？** 因为它**无法客观评估自己的工作**。

---

## 核心问题：模型不能既当运动员又当裁判

Anthropic 在研究长时间运行的 AI 任务时发现了一个关键问题：

> **当同一个模型既生成代码又评估代码时，它会：**
> - 把平庸的输出称赞为"完成"
> - 跳过边缘情况和错误处理
> - 遗漏集成问题
> - 接受不完整的解决方案
> - 为偷懒找理由

这就像让学生自己批改自己的试卷——分数可能虚高。

### 人类也会这样

这不是 AI 特有的问题。心理学家称之为**确认偏误**：

- 自己写的代码，自己很难发现 bug
- 自己设计的方案，自己很难看到漏洞
- 自己做的产品，自己很难客观评价

**解决方案？找别人来评审。**

---

## Anthropic 的方案：GAN 启发的多智能体架构

如果你了解 GAN（生成对抗网络），这个架构会觉得很自然：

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
| **Generator** | 实现者 | 按规格写代码，想快速完成 |
| **Evaluator** | 评估者 | 挑毛病，找问题，严格把关 |

**关键洞察**：Generator 和 Evaluator 有**对立的目标**，就像 GAN 的生成器和判别器。这种对抗产生更好的输出。

---

## Sprint Contract：先协商"完成"，再开始写代码

多智能体架构的第二个创新是 **Sprint Contract 机制**：

### 传统流程的问题

```
你：帮我写个登录功能
AI：好的，开始写代码...
AI：写完了！
你：等等，密码没加密？
AI：哦，我补上
你：还有验证码呢？
AI：抱歉，再加...
你：错误提示怎么是英文的？
AI：我再改...
```

范围不断蔓延，"完成"的定义不断变化。

### Sprint Contract 流程

```
Generator：我提议这个 Contract：
  - 用户可以用邮箱+密码登录
  - 密码使用 bcrypt 加密
  - 登录失败显示具体错误
  - 支持"记住我"功能
  - 排除：OAuth 登录、密码找回

Evaluator：评审意见：
  ✅ 可测试：每个条件都能验证
  ✅ 完整：覆盖登录核心流程
  ⚠️ 缺少：密码强度验证
  ⚠️ 缺少：登录失败次数限制

Generator：接受，补充这两项到 Contract

Evaluator：Contract 通过 ✅
```

**先协商"完成"的标准，再开始实现。**

### Contract 的威力

| 没有 Contract | 有 Contract |
|---------------|-------------|
| 范围不断蔓延 | 边界清晰 |
| "完成"定义模糊 | 标准明确 |
| 评估有移动目标 | 客观可测量 |
| 开发者觉得冤枉 | 公平透明 |

---

## 评估标准：从"好的 UX"到"3 次点击内完成"

好的评估标准必须是**可量化**的：

### ❌ 坏标准

- "好的 UX"
- "快速的性能"
- "代码整洁"
- "正确工作"

**问题**：不同人理解不同，无法客观判断。

### ✅ 好标准

| 坏标准 | 好标准 |
|--------|--------|
| "好的 UX" | "用户可以在 3 次点击内完成注册" |
| "快速的性能" | "API 响应时间 < 200ms" |
| "代码整洁" | "函数长度 < 50 行，圈复杂度 < 10" |
| "正确工作" | "测试用例覆盖率 > 80%，全部通过" |

### 可测试性测试

每个标准必须通过这 4 个问题：

1. 我能在 5 分钟内观察到吗？
2. 两个不同的人会得出相同结论吗？
3. 有清晰的 YES/NO 边界吗？
4. 我能为这个写自动化测试吗？

**任何答案是 NO，就必须重写标准。**

---

## Context Reset：让 AI 能"失忆"但不忘事

长时间运行的 AI 任务有个问题：上下文越来越长，最终达到限制。

传统方案是压缩上下文（compaction），但会丢失细节。

### Anthropic 的创新：Context Reset

```
Session 1 (Generator)
    │
    └─ 创建 Handoff Artifact：
       - 完成了什么
       - 当前状态
       - 下一步做什么
       - 关键决策
       - 待解决问题
       │
       ▼
Session 2 (Evaluator，全新的上下文)
    │
    └─ 读取 Handoff Artifact：
       - 无偏差地评估 Generator 的工作
       - 发现 Generator 忽略的问题
```

**关键洞察**：新的 Evaluator session 没有"构建"的心理包袱，可以更客观地评估。

---

## harness-creator：一键部署这套架构

我把 Anthropic 的这些最佳实践打包成了一个 Claude Code skill：

### 安装（一条命令）

```bash
npx skills add https://github.com/fanlw0816/harness-creator --skill harness-creator
```

### 使用

```
/harness-creator [你的项目目录]
```

### 它会做什么

1. **自动分析你的项目**
   - 检测项目类型（Node.js / Python / ...）
   - 识别技术栈
   - 发现模块边界

2. **生成定制化的 harness 框架**
   ```
   你的项目/.claude/
   ├── agents/          # Planner, Generator, Evaluator
   ├── skills/          # start, checkpoint, sprint-contract...
   ├── hooks/           # 代码验证、密钥检测...
   ├── rules/           # 路径范围的编码规范
   └── evaluation/      # 评估标准模板
   ```

3. **支持多种架构**
   - 单项目
   - Monorepo
   - 微服务

4. **支持 0→1 和 1→N**
   - 新项目：完整 brainstorm 流程
   - 现有项目：自动分析快速接入

---

## 实际效果对比

| 场景 | 传统 AI 编程 | 多智能体 + Sprint Contract |
|------|-------------|---------------------------|
| **功能完整性** | 经常遗漏边缘情况 | Contract 明确规定，Evaluator 检查 |
| **代码质量** | "能跑就行" | 有客观评估标准 |
| **安全问题** | 经常忽略 | Hook 自动检测密钥泄露 |
| **迭代效率** | 来回修改，范围蔓延 | Contract 约束，迭代高效 |
| **长期任务** | 上下文溢出，丢失信息 | Context Reset 有序交接 |

---

## 快速上手

### 1. 安装 skill

```bash
npx skills add https://github.com/fanlw0816/harness-creator --skill harness-creator
```

### 2. 在你的项目中运行

```bash
cd your-project
claude
```

```
/harness-creator .
```

### 3. 按提示完成生成

对于新项目，会经过 6 个 brainstorm 阶段：

1. **Discovery** - 分析项目类型
2. **Vision** - 定义产品目标
3. **Tech** - 选择技术栈
4. **Architecture** - 设计项目结构
5. **Customize** - 添加自定义组件
6. **Confirm** - 最终确认

### 4. 开始使用

```bash
claude
```

```
/start
```

`/start` 会检查是否有之前保存的进度，或者开始新的开发流程。

---

## 核心价值总结

| 价值 | 说明 |
|------|------|
| **GAN 启发的多智能体架构** | Generator 和 Evaluator 对抗，产生更好输出 |
| **Sprint Contract 机制** | 先定义"完成"，再开始写代码 |
| **客观评估标准** | 从主观判断到可量化指标 |
| **Context Reset 协议** | 支持长时间任务，无偏差交接 |
| **一键部署** | 一条命令获得完整框架 |

---

## 参考资料

- [Anthropic: Harness Design for Long-Running Apps](https://www.anthropic.com/engineering/harness-design-long-running-apps) - 本文核心思想来源
- [GitHub: harness-creator](https://github.com/fanlw0816/harness-creator) - 开源项目地址

---

## 开源地址

GitHub: [https://github.com/fanlw0816/harness-creator](https://github.com/fanlw0816/harness-creator)

包含：
- 完整的多智能体模板
- Web 开发领域模板
- 评估标准和 Contract 模板
- 安全 Hooks
- 详细文档（中英双语）

---

## 最后

AI 写代码不应该是"让它试试看，然后自己 debug"。

**正确的方式是：建立结构化的工作流，让专业的智能体做专业的事。**

- Planner 负责想清楚
- Generator 负责做出来  
- Evaluator 负责把好关

这就是 Anthropic 工程师的工作方式，现在你可以一键部署到自己的项目里。

---

**如果这篇文章对你有帮助，欢迎点赞收藏，也欢迎到 GitHub 给个 Star ⭐**

有问题欢迎评论区讨论！