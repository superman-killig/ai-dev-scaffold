# 项目 AI 助手指南

> 本文件由 [ai-dev-scaffold](https://github.com/superman-killig/ai-dev-scaffold) 生成。
> 首次使用请填写 `TODO` 占位内容,然后删除本行提示。

本项目采用 **OpenSpec + 自定义 Skills** 混合方式,实现规范驱动的开发流程。

---

## 一、项目概览

### 项目名称
<!-- TODO: {{PROJECT_NAME}} -->

### 技术栈
<!-- TODO: 补充实际技术栈 -->
- 语言:
- 框架:
- 数据库:
- 部署:

### 架构约定
<!-- TODO: 补充架构设计原则、模块划分、命名规范等 -->

### 编码规范
<!-- TODO: 补充代码风格、目录结构、文件命名等 -->

---

## 二、OpenSpec 规范驱动工作流

本项目使用 [OpenSpec CLI](https://github.com/Fission-AI/OpenSpec) 管理需求、设计和变更。

### 核心流程

```
提出变更 → 生成规格 → 实施代码 → 审查验证 → 归档沉淀
```

#### 1. 提出变更 (Propose)
```bash
/opsx:propose "需求描述或变更名称"
```
**产出**: 在 `openspec/changes/<变更名>/` 下生成:
- `proposal.md` — 需求动机、目标、非目标
- `design.md` — 技术方案、架构设计
- `tasks.md` — 实施任务清单

**何时使用**:
- 新增功能
- 重大重构
- API 变更
- 架构调整

#### 2. 实施变更 (Apply)
```bash
/opsx:apply <变更名>
```
**行为**: AI 根据 `tasks.md` 逐步实现代码,对齐 `design.md` 的设计方案。

**注意**:
- 实施过程中如发现设计偏差,应先更新 `design.md`,再继续实施
- 实施完成后运行 `/code-review` 进行规范审查

#### 3. 归档变更 (Archive)
```bash
/opsx:archive <变更名>
```
**行为**:
- 将 `design.md`、关键决策等归档到 `openspec/specs/`
- 将变更记录移至 `openspec/changes/archive/`
- 更新项目文档

**何时归档**:
- 变更已合并到主分支
- 测试通过
- Code Review 通过

#### 4. 探索模式 (Explore)
```bash
/opsx:explore
```
**用途**: 深入思考、调研技术方案、澄清需求,**不直接写代码**。

---

## 三、自定义 Skills(增强环节)

### `/code-review` — 代码审查增强
基于 OpenSpec 规范进行代码审查。检查 9 项内容,输出符合度评分、偏离清单、改进建议(P0/P1/P2)和审查结论。详见 `.kiro/skills/code-review/SKILL.md`。

### `/git-commit` — Git 提交规范
基于 OpenSpec 变更生成符合 Conventional Commits 规范的提交信息,包含 `OpenSpec Change:` 和 `规范引用:` 字段。详见 `.kiro/skills/git-commit/SKILL.md`。

### `/spec-sync` — 规范同步检查
检查代码实现与 OpenSpec 规范的同步状态,识别 4 类问题:缺失规范/过时规范/未实现规范/偏离规范。详见 `.kiro/skills/spec-sync/SKILL.md`。

### `/impact-analysis` — 变更影响分析
从代码/数据/文档/测试/部署 5 个维度分析变更影响,输出三级风险分级和可勾选行动清单。详见 `.kiro/skills/impact-analysis/SKILL.md`。

---

## 四、Hooks 配置(兜底层)

<!-- TODO: 如启用 hooks,在 .claude/settings.local.json 中配置,并在此说明实际策略 -->

hooks 模板位于 `.claude/settings.local.json`(默认全部注释)。建议启用:
- `PreToolUse(Bash, git commit)`: 拦截提交,检查是否符合 `/git-commit` 规范
- `PreCompact` 或人工触发: 在提 PR 前调用 `/code-review`

---

## 五、完整工作流示例

```bash
# 1️⃣ 提出变更提案
/opsx:propose "add user authentication"

# 2️⃣ (可选)复杂变更做影响分析
/impact-analysis

# 3️⃣ 实施变更
/opsx:apply add-user-auth

# 4️⃣ 代码审查
/code-review

# 5️⃣ 提交代码
/git-commit
git add . && git commit

# 6️⃣ 合并后归档
/opsx:archive add-user-auth
```

---

## 六、快速上手

### 第一次接触项目?
1. 读 `openspec/specs/` 了解已归档规格
2. 读 `openspec/changes/` 了解进行中的变更
3. 运行 `/opsx:explore` 探索代码库

### 开始新功能?
1. 先 `/opsx:propose`,**不要直接写代码**
2. 提案通过后运行 `/opsx:apply`
3. 完成后运行 `/code-review` 自查

### 修复小 Bug?
- 简单修复(< 20 行):直接改,提交时用 `/git-commit`
- 复杂修复:仍走 `/opsx:propose` 流程

---

## 七、常见问题

### Q: 什么情况必须走 OpenSpec 变更提案?
- ✅ 新增功能 / API 变更 / 架构调整 / 数据模型变更
- ❌ 简单 Bug 修复(< 20 行) / 文档更新 / 代码格式调整

### Q: 实施中发现设计问题?
先更新 `design.md`,必要时重新审查,再继续实施。

### Q: 能绕过 hooks 吗?
技术上可以(`--no-verify`),但强烈不建议。

---

## 附录

- [OpenSpec 官方文档](https://github.com/Fission-AI/OpenSpec)
- [OpenSpec 配置](./openspec/config.yaml)
- [Skills 索引](./.kiro/skills/index.md)
- [脚手架仓库](https://github.com/superman-killig/ai-dev-scaffold)

---

**脚手架版本**: {{SCAFFOLD_VERSION}}
**生成时间**: {{INIT_DATE}}
**维护者**: <!-- TODO: 填写团队负责人 -->
