---
name: impact-analysis
description: 分析当前变更对系统的影响范围，覆盖代码、数据、文档、测试、部署五个维度。Use before implementing complex changes or when reviewing a proposal to assess blast radius.
license: MIT
compatibility: Requires openspec CLI.
metadata:
  author: custom
  version: "1.0"
---

# /impact-analysis

分析当前变更对系统的影响范围。

**输入:** Change ID 或直接分析当前未归档的变更

**分析维度:**

1. **代码影响**
   - 涉及的模块/文件
   - 依赖关系变化
   - API 变更

2. **数据影响**
   - 数据库 Schema 变更
   - 数据迁移需求
   - 数据一致性风险

3. **文档影响**
   - 需要更新的文档
   - API 文档变更
   - 用户手册更新

4. **测试影响**
   - 新增测试需求
   - 回归测试范围
   - 性能测试要求

5. **部署影响**
   - 配置变更
   - 环境要求
   - 回滚方案

**输出示例:**
```markdown
## 变更影响分析报告
**Change:** add-user-login

### 🔴 高风险影响
- 认证中间件变更影响所有 API
- 用户表 Schema 变更需要迁移

### 🟡 中风险影响
- 登录接口变更影响前端调用
- 新增依赖包需要安装

### 🟢 低风险影响
- 日志格式调整
- 错误码新增

### 📋 行动清单
- [ ] 创建数据库迁移脚本
- [ ] 更新 API 文档
- [ ] 通知前端团队接口变更
- [ ] 准备回滚方案
```

**集成 OpenSpec:**
- 自动更新 `openspec/changes/<id>/` 中的影响分析文档
- 生成的文件作为 proposal 的补充

**执行步骤:**
1. 定位当前变更: 从参数读取 Change ID，或扫描 `openspec/changes/` 未归档的变更
2. 读取 proposal.md / design.md / tasks.md 理解变更意图
3. 结合 `git diff` 与规范定义，按五个维度扫描影响
4. 生成结构化报告并按风险分级
5. 询问用户是否将报告写入 `openspec/changes/<id>/impact.md`

**重要规则:**
- 报告中每一条影响必须能追溯到具体的代码/规范/配置文件
- 风险分级要有明确依据（用户可见性、数据可逆性、依赖广度）
- 行动清单必须可执行、可勾选，不做模糊建议
