# ai-dev-scaffold

**OpenSpec + 自定义 Skills** 混合开发脚手架。一行命令,把规范驱动的 AI 开发流程装到任何项目里。

---

## 快速开始

### 前置条件
- 已安装 [OpenSpec CLI](https://github.com/Fission-AI/OpenSpec) (`npm i -g openspec` 或对应方式)
- 项目使用 Claude Code(或兼容 `.Claude Code/skills/` 的 AI 工具)

### 安装到新项目

```bash
cd my-new-project/

# 方式 1: 远程一行命令(推荐)
curl -sSL https://raw.githubusercontent.com/superman-killig/ai-dev-scaffold/main/init.sh | bash

# 方式 2: 本地脚手架
bash ~/ai-dev-scaffold/init.sh

# 方式 3: 覆盖已有文件(慎用,不建议)
bash init.sh --force
```

### 完整初始化流程

```bash
cd my-new-project/
openspec init --tools kiro --force            # 1. 初始化 OpenSpec
bash ~/ai-dev-scaffold/init.sh                # 2. 装脚手架
# 3. 编辑 AGENTS.md 填 TODO
# 4. 编辑 openspec/config.yaml 填 context
```

---

## 装了什么

```
your-project/
├── AGENTS.md                              ← 项目 AI 指南(带占位符,需填)
├── CLAUDE.md                              ← 转发到 AGENTS.md,Claude Code 自动加载
├── .kiro/skills/
│   ├── code-review/SKILL.md               ← /code-review
│   ├── git-commit/SKILL.md                ← /git-commit
│   ├── spec-sync/SKILL.md                 ← /spec-sync
│   ├── impact-analysis/SKILL.md           ← /impact-analysis
│   └── index.md                           ← Skills 注册清单
└── .claude/
    └── settings.local.json                ← hooks 骨架(默认全部注释)
```

**不会动的东西**:
- `openspec/` 目录(由 `openspec init` 生成,脚手架不覆盖)
- 项目源代码
- 已有的 `.git/`

---

## 安装脚本行为

- **幂等**: 重复运行安全
- **不覆盖**: 已存在文件默认备份为 `.bak.YYYYMMDDHHMMSS`
- **占位符渲染**: `AGENTS.md` 里 `{{PROJECT_NAME}}` / `{{INIT_DATE}}` / `{{SCAFFOLD_VERSION}}` 自动替换
- **openspec 检测**: 未初始化会提示,可用 `--skip-openspec-check` 跳过

---

## 命令行选项

```
--force                  覆盖已有文件(不备份)。慎用。
--from-local <path>      指定本地脚手架路径,不走远程
--skip-openspec-check    跳过 openspec/ 目录检查
-h, --help               显示帮助
```

---

## Skills 一览

| 命令 | 用途 |
|------|------|
| `/opsx:propose` | 创建变更提案(OpenSpec 官方) |
| `/opsx:apply` | 实施变更(OpenSpec 官方) |
| `/opsx:archive` | 归档变更(OpenSpec 官方) |
| `/opsx:explore` | 探索模式(OpenSpec 官方) |
| `/code-review` | 基于规范的代码审查(自定义) |
| `/git-commit` | Conventional Commits + OpenSpec 关联(自定义) |
| `/spec-sync` | 检查代码与规范同步状态(自定义) |
| `/impact-analysis` | 5 维度变更影响分析(自定义) |

---

## 升级脚手架

Skills 或模板有更新时:

```bash
cd my-project/
bash ~/ai-dev-scaffold/init.sh            # 已存在文件会自动备份
# 对比 .bak 文件和新文件,手动 merge 本地定制
```

如果你只改了 Skills 没改 AGENTS.md,建议 `--force` 覆盖 skills 目录,再重新走一遍 AGENTS.md 的填写。

---

## 定制脚手架

想加自己的 Skill 或修改 hooks 模板:

```bash
cd ~/ai-dev-scaffold/
# 编辑 templates/skills/your-skill/SKILL.md
# 或编辑 templates/settings.json.template
# 提升 VERSION
git commit && git push
```

新项目跑 `init.sh` 时就会用最新版本。

---

## 目录结构

```
ai-dev-scaffold/
├── README.md                              ← 本文件
├── VERSION                                ← 语义化版本号
├── init.sh                                ← 一行命令入口
└── templates/
    ├── AGENTS.md                          ← 项目 AI 指南模板
    ├── CLAUDE.md                          ← Claude Code 转发文件
    ├── settings.json.template             ← hooks 骨架
    └── skills/
        ├── code-review/SKILL.md
        ├── git-commit/SKILL.md
        ├── spec-sync/SKILL.md
        ├── impact-analysis/SKILL.md
        └── index.md
```

---

## FAQ

### Q: 为什么 skills 放在 `.kiro/skills/` 而不是 `.claude/skills/`?
因为 OpenSpec CLI 用 `--tools kiro` 初始化时生成的是 `.kiro/` 目录,把自定义 skills 放同一位置便于统一管理。如果你的项目用 `.claude/skills/`,改 `init.sh` 里对应路径即可。

### Q: hooks 为什么默认关闭?
新项目不一定有 `scripts/check-commit-msg.sh` 等依赖脚本,直接开启会报错。默认注释成 `_disabled_*` 前缀,你需要时手动开启对应 hook。

### Q: 能给非 Claude Code 的项目用吗?
可以。AGENTS.md 是通用的,skills 的 `SKILL.md` 也是纯 markdown。其他 AI 工具需要看它们各自如何加载 skills。

### Q: 老项目已经有 AGENTS.md 了,会被覆盖吗?
不会。默认备份为 `AGENTS.md.bak.YYYYMMDDHHMMSS`,你需要手动 merge。除非用 `--force`。

---

**Version**: see [VERSION](./VERSION)
