# Claude Code 项目指南

本项目的完整开发规范、工作流程和 AI 协作指南详见:

@AGENTS.md

---

## 快速参考

### OpenSpec 核心命令
- `/opsx:propose` — 提出变更提案
- `/opsx:apply` — 实施变更
- `/opsx:archive` — 归档变更
- `/opsx:explore` — 探索模式(思考,不实施)

### 自定义 Skills
- `/code-review` — 代码审查(安全/性能/测试/规范对齐)
- `/git-commit` — 生成规范的 Git 提交信息
- `/spec-sync` — 检查代码与规格文档同步状态
- `/impact-analysis` — 复杂变更的影响分析

### 开发流程
```
提出提案 → 审查 → 实施 → 代码审查 → 提交 → 归档
```

详细说明和示例见 [AGENTS.md](./AGENTS.md)。
