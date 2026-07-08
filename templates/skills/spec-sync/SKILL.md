---
name: spec-sync
description: 检查代码实现与 OpenSpec 规范的同步状态，识别缺失、过时、未实现或偏离规范的地方。Use for periodic audits or before releases to ensure code stays aligned with specs.
license: MIT
compatibility: Requires openspec CLI.
metadata:
  author: custom
  version: "1.0"
---

# /spec-sync

检查代码实现与 OpenSpec 规范的同步状态。

**功能:**
扫描当前代码库，识别与规范不同步的地方。

**检查内容:**
1. **缺失规范**: 有代码实现但无对应规范文档
2. **过时规范**: 规范已更新但代码未跟进
3. **未实现规范**: 规范中定义了功能但代码中未实现
4. **偏离规范**: 代码实现与规范描述不一致

**输出格式:**
```markdown
## 📊 规范同步报告

### ✅ 同步状态良好
- 规范: specs/user-auth.md
- 实现: src/auth/
- 状态: 完全同步

### ⚠️ 需要关注
- 规范: specs/payment.md
- 实现: src/payment/
- 问题:
  - 规范定义支持微信支付，代码中缺失
  - 代码中实现了支付宝退款，规范中未定义

### ❌ 严重偏离
- 规范: specs/data-export.md
- 实现: src/export/
- 问题: 完全未实现，规范已创建但无代码
```

**处理建议:**
- 自动生成同步任务清单
- 建议执行 `/opsx:propose` 更新规范
- 或建议执行 `/opsx:apply` 补充实现

**执行步骤:**
1. 遍历 `openspec/specs/` 下所有规范文档
2. 通过规范中的模块引用、API 定义等定位对应代码
3. 对比规范条款与代码实现，标记差异
4. 遍历主要代码目录，识别未在规范中定义的功能
5. 生成结构化的同步报告

**重要规则:**
- 只识别问题，不擅自修改代码或规范
- 报告中每一项问题必须给出规范/代码的具体路径
- 建议的处理动作必须对应到具体的 OpenSpec 命令
