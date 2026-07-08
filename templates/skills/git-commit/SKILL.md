---
name: git-commit
description: 基于 OpenSpec 变更生成符合 Conventional Commits 规范的提交信息。Use before committing code to generate a规范的提交信息 from staged changes.
license: MIT
compatibility: Requires openspec CLI.
metadata:
  author: custom
  version: "1.0"
---

# /git-commit

基于 OpenSpec 变更生成符合 Conventional Commits 规范的提交信息。

**前置条件:**
- 明确当前 Change ID (从 `openspec/changes/` 获取)
- 当前有未提交的代码变更

**提交信息生成规则:**

**类型:**
- `feat`: 新功能（对应 OpenSpec proposal）
- `fix`: Bug 修复
- `docs`: 文档更新（openspec/ 中的文档变更）
- `style`: 代码格式调整
- `refactor`: 重构
- `perf`: 性能优化
- `test`: 测试相关
- `chore`: 构建/工具变更

**格式:**

```
<type>(<scope>): <简短描述>

<详细描述>

OpenSpec Change: <change-id>
规范引用: specs/<spec-name>.md
```

**示例:**

```
feat(auth): 实现用户登录功能

- 支持邮箱密码登录
- 支持 JWT token 生成和验证
- 包含登录失败次数限制

OpenSpec Change: add-user-login
规范引用: specs/user-authentication.md
```

**执行步骤:**
1. 查看 `openspec/changes/` 找到当前活跃的 Change
2. 读取对应的 proposal 了解变更内容
3. 检查 `git status` 和 `git diff` 了解代码变更
4. 生成符合规范的提交信息
5. 询问用户是否执行 `git commit`

**交互模式:**
- 生成提交信息后，询问用户确认
- 提供选项：确认提交 / 修改描述 / 取消
- 如果用户选择确认，自动执行 `git commit -m "..."`

**安全规则:**
- 不自动强制推送
- 提交前检查是否有未暂存的变更
- 建议拆分大型变更（超过 5 个文件）为多个提交
