# Claude Code Skills 索引

本项目采用 **OpenSpec CLI + 自定义 Skills** 混合方案。以下是所有可用 Skills 的注册清单。

---

## 核心 OpenSpec 命令（由 CLI 提供）

| 命令 | 用途 | Skill 目录 |
|------|------|-----------|
| `/opsx:propose` | 创建变更提案（proposal + design + tasks） | `openspec-propose/` |
| `/opsx:apply` | 应用变更（按 tasks.md 实施代码） | `openspec-apply-change/` |
| `/opsx:archive` | 归档变更（写入 specs，移入 archive） | `openspec-archive-change/` |
| `/opsx:explore` | 探索模式（只思考、不实施） | `openspec-explore/` |

> 命令名以实际 prompts 定义为准（见 `.kiro/prompts/opsx-*.prompt.md`）。

---

## 自定义增强 Skills

| 命令 | 用途 | Skill 目录 |
|------|------|-----------|
| `/code-review` | OpenSpec 驱动的代码审查（规范对齐 + 质量检查） | `code-review/` |
| `/git-commit` | 生成符合 Conventional Commits 规范的提交信息 | `git-commit/` |
| `/spec-sync` | 检查代码实现与 OpenSpec 规范的同步状态 | `spec-sync/` |
| `/impact-analysis` | 变更影响分析（代码/数据/文档/测试/部署五维度） | `impact-analysis/` |

---

## 使用场景速查

### 新功能开发
```
/opsx:propose → 人工审查 → /opsx:apply → /code-review → /git-commit → /opsx:archive
```

### 复杂变更前评估
```
/opsx:propose → /impact-analysis → 人工审查 → /opsx:apply
```

### 定期规范巡检
```
/spec-sync  → 根据报告执行 /opsx:propose 或 /opsx:apply 修复
```

### 只想思考、不写代码
```
/opsx:explore
```

---

## Skill 文件结构约定

每个 Skill 必须包含：
- `SKILL.md`（必需）：frontmatter + 说明正文
- frontmatter 必需字段：`name`、`description`
- 目录名 = Skill 名 = frontmatter 中的 `name`

新增 Skill 后请同步更新本索引文件和 [AGENTS.md](../../AGENTS.md) 的第三章节。

---

**最后更新:** 2026-07-08
