#!/usr/bin/env bash
# ai-dev-scaffold init.sh
# 将 OpenSpec + 自定义 Skills 脚手架安装到当前项目
#
# Usage:
#   curl -sSL https://raw.githubusercontent.com/superman-killig/ai-dev-scaffold/main/init.sh | bash
#   bash ~/ai-dev-scaffold/init.sh                            # 本地方式
#   bash init.sh --force                                      # 覆盖已有文件
#   bash init.sh --from-local ~/ai-dev-scaffold               # 显式指定本地脚手架路径
#   bash init.sh --skip-openspec-check                        # 跳过 openspec 初始化检查

set -euo pipefail

# ==================== 配置 ====================
SCAFFOLD_REPO="${SCAFFOLD_REPO:-https://github.com/superman-killig/ai-dev-scaffold}"
SCAFFOLD_RAW="${SCAFFOLD_RAW:-https://raw.githubusercontent.com/superman-killig/ai-dev-scaffold/main}"

FORCE=false
FROM_LOCAL=""
SKIP_OPENSPEC_CHECK=false

# ==================== 颜色 ====================
if [ -t 1 ]; then
  C_RESET=$'\033[0m'; C_RED=$'\033[31m'; C_GREEN=$'\033[32m'
  C_YELLOW=$'\033[33m'; C_BLUE=$'\033[34m'; C_BOLD=$'\033[1m'
else
  C_RESET=""; C_RED=""; C_GREEN=""; C_YELLOW=""; C_BLUE=""; C_BOLD=""
fi

log()  { printf "%s[scaffold]%s %s\n" "$C_BLUE" "$C_RESET" "$*"; }
ok()   { printf "%s[  ok  ]%s %s\n" "$C_GREEN" "$C_RESET" "$*"; }
warn() { printf "%s[ warn ]%s %s\n" "$C_YELLOW" "$C_RESET" "$*"; }
err()  { printf "%s[error ]%s %s\n" "$C_RED" "$C_RESET" "$*" >&2; }

# ==================== 参数解析 ====================
while [ $# -gt 0 ]; do
  case "$1" in
    --force)                FORCE=true; shift ;;
    --from-local)           FROM_LOCAL="$2"; shift 2 ;;
    --skip-openspec-check)  SKIP_OPENSPEC_CHECK=true; shift ;;
    -h|--help)
      grep -E '^# ' "$0" | sed 's/^# \?//'
      exit 0 ;;
    *) err "未知参数: $1"; exit 2 ;;
  esac
done

# ==================== 前置检查 ====================
log "开始安装 ai-dev-scaffold..."
log "当前目录: $(pwd)"

# 1. 检查 openspec
if [ "$SKIP_OPENSPEC_CHECK" = false ]; then
  if [ ! -d "openspec" ]; then
    warn "未检测到 openspec/ 目录。"
    warn "建议先运行: openspec init --tools kiro --force"
    warn "或使用 --skip-openspec-check 跳过此检查。"
    read -r -p "继续安装脚手架? [y/N] " ans
    case "$ans" in
      y|Y|yes|YES) log "继续安装..." ;;
      *) log "已取消。"; exit 0 ;;
    esac
  else
    ok "检测到 openspec/ 目录"
  fi
fi

# 2. 准备源目录(本地 or 临时下载)
CLEANUP_TMP=""
if [ -n "$FROM_LOCAL" ]; then
  if [ ! -d "$FROM_LOCAL/templates" ]; then
    err "本地路径无效或缺少 templates/ 子目录: $FROM_LOCAL"
    exit 1
  fi
  SRC="$FROM_LOCAL"
  log "使用本地脚手架: $SRC"
else
  # 从远程下载到临时目录
  TMP_DIR="$(mktemp -d)"
  CLEANUP_TMP="$TMP_DIR"
  log "从远程下载脚手架到 $TMP_DIR..."
  if command -v git >/dev/null 2>&1; then
    git clone --depth 1 "$SCAFFOLD_REPO" "$TMP_DIR/scaffold" >/dev/null 2>&1 || {
      err "git clone 失败: $SCAFFOLD_REPO"
      err "请检查网络或使用 --from-local 指定本地路径"
      exit 1
    }
    SRC="$TMP_DIR/scaffold"
  else
    err "未安装 git,且未使用 --from-local。请先安装 git 或指定本地路径。"
    exit 1
  fi
fi

# 清理临时目录
cleanup() {
  if [ -n "$CLEANUP_TMP" ] && [ -d "$CLEANUP_TMP" ]; then
    rm -rf "$CLEANUP_TMP"
  fi
}
trap cleanup EXIT

# 3. 读取脚手架版本
SCAFFOLD_VERSION="unknown"
if [ -f "$SRC/VERSION" ]; then
  SCAFFOLD_VERSION="$(tr -d '[:space:]' < "$SRC/VERSION")"
fi
ok "脚手架版本: $SCAFFOLD_VERSION"

# ==================== 复制工具函数 ====================
# safe_copy <src> <dst>
# - 目标存在且非 --force: 备份为 .bak.YYYYMMDDHHMMSS 后覆盖
safe_copy() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ "$FORCE" = false ]; then
    local ts backup
    ts="$(date +%Y%m%d%H%M%S)"
    backup="${dst}.bak.${ts}"
    warn "文件已存在,备份: $dst -> $backup"
    cp -f "$dst" "$backup"
  fi
  cp -f "$src" "$dst"
  ok "写入: $dst"
}

# 变量替换 <src> <dst>
render_template() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ "$FORCE" = false ]; then
    local ts backup
    ts="$(date +%Y%m%d%H%M%S)"
    backup="${dst}.bak.${ts}"
    warn "文件已存在,备份: $dst -> $backup"
    cp -f "$dst" "$backup"
  fi
  local project_name init_date
  project_name="$(basename "$(pwd)")"
  init_date="$(date +%Y-%m-%d)"
  sed \
    -e "s|{{PROJECT_NAME}}|${project_name}|g" \
    -e "s|{{INIT_DATE}}|${init_date}|g" \
    -e "s|{{SCAFFOLD_VERSION}}|${SCAFFOLD_VERSION}|g" \
    "$src" > "$dst"
  ok "渲染: $dst"
}

# ==================== 执行安装 ====================
log "开始复制文件..."

# 1) Skills(4 个自定义 + index.md)
for skill in code-review git-commit spec-sync impact-analysis; do
  safe_copy "$SRC/templates/skills/$skill/SKILL.md" ".kiro/skills/$skill/SKILL.md"
done
safe_copy "$SRC/templates/skills/index.md" ".kiro/skills/index.md"

# 2) 根说明文件(带占位符渲染)
render_template "$SRC/templates/AGENTS.md" "AGENTS.md"
safe_copy       "$SRC/templates/CLAUDE.md" "CLAUDE.md"

# 3) hooks 模板 -> .claude/settings.local.json(默认全部注释,不影响项目)
safe_copy "$SRC/templates/settings.json.template" ".claude/settings.local.json"

# ==================== 后续提示 ====================
echo
printf "%s%s✅ 脚手架安装完成%s\n" "$C_GREEN" "$C_BOLD" "$C_RESET"
echo
echo "接下来的步骤:"
echo "  1. 编辑 AGENTS.md,填写 TODO 占位(技术栈/架构/编码规范)"
echo "  2. 如未初始化 openspec,运行: openspec init --tools kiro"
echo "  3. 编辑 openspec/config.yaml 补充 context 项目上下文"
echo "  4. 如需启用 hooks,编辑 .claude/settings.local.json 取消 _disabled_ 前缀"
echo "  5. 测试自定义 Skills: /code-review, /git-commit, /spec-sync, /impact-analysis"
echo
echo "备份的旧文件(如有): 以 .bak.YYYYMMDDHHMMSS 为后缀"
echo "脚手架仓库: $SCAFFOLD_REPO"
