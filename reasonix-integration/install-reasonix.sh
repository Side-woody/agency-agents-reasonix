# ============================================================
# Reasonix Agent 适配 — 需要合并到 scripts/install.sh
# ============================================================
# 将此代码块插入 install.sh 中。
#
# 需要在以下位置做改动：
# 1. 在 ALL_TOOLS 数组中加 "reasonix"
# 2. 在 usage() 注释中加 reasonix 说明行
# 3. 在 is_detected() 函数中加 detect_reasonix 分支
# 4. 在 tool_label() 函数中加 reasonix 分支
# 5. 在 install_tool() 函数中加 reasonix 分支
# 6. 添加 install_reasonix() 函数
# 7. 添加 detect_reasonix() 函数
# ============================================================

# --- 检测 Reasonix ---
# Reasonix 技能目录可通过多种方式定位：
# 1. 全局默认：~/.reasonix/skills/ 或 ~/.local/share/reasonix/skills/
# 2. 项目级：.reasonix/skills/（当前目录）
# 3. 环境变量：$REASONIX_SKILLS_DIR
# 4. config.toml 的 [skills].paths 中配置的路径

detect_reasonix() {
  # 检查环境变量指定的目录
  [[ -n "${REASONIX_SKILLS_DIR:-}" && -d "$REASONIX_SKILLS_DIR" ]] && return 0
  # 检查全局默认目录
  [[ -d "${HOME}/.reasonix" ]] && return 0
  [[ -d "${HOME}/.local/share/reasonix" ]] && return 0
  # 检查项目级目录
  [[ -d ".reasonix" ]] && return 0
  return 1
}

# --- Reasonix 标签 ---
tool_label_reasonix() {
  printf "%-14s  %s" "Reasonix" "(SKILL.md 技能)"
}

# --- Reasonix 安装器 ---
# 安装策略：
#   优先级：$REASONIX_SKILLS_DIR > .reasonix/skills/ (项目级) > ~/.reasonix/skills/ (全局)
#   如果检测到 config.toml 中有 [skills].paths，也会尝试写入

install_reasonix() {
  local src="$INTEGRATIONS/reasonix"
  local dest=""

  # 确定安装目标目录（优先级从高到低）
  if [[ -n "${REASONIX_SKILLS_DIR:-}" ]]; then
    dest="$REASONIX_SKILLS_DIR"
  elif [[ -d ".reasonix/skills" ]]; then
    dest=".reasonix/skills"
  elif [[ -d "${HOME}/.reasonix/skills" ]]; then
    dest="${HOME}/.reasonix/skills"
  elif [[ -d "${HOME}/.local/share/reasonix/skills" ]]; then
    dest="${HOME}/.local/share/reasonix/skills"
  else
    # 默认：安装到 .reasonix/skills/（项目级）
    dest="${PWD}/.reasonix/skills"
    warn "Reasonix: 未检测到配置，默认安装到 ${dest}"
    warn "提示: 将此路径加入 config.toml 的 [skills].paths 即可生效"
  fi

  [[ -d "$src" ]] || { err "integrations/reasonix 不存在。请先运行 convert.sh --tool reasonix"; return 1; }

  local count=0
  local d
  while IFS= read -r -d '' d; do
    local name; name="$(basename "$d")"
    [[ -f "$d/SKILL.md" ]] || continue
    mkdir -p "$dest/$name"
    cp "$d/SKILL.md" "$dest/$name/SKILL.md"
    (( count++ )) || true
  done < <(find "$src" -mindepth 1 -maxdepth 1 -type d -print0)

  ok "Reasonix: $count 个技能 -> $dest"
  warn "提示: 如果技能未生效，请确保 $dest 已加入 Reasonix config.toml："
  warn "      [skills]"
  warn "      paths = [\"$dest\"]"
}

# --- 在以下函数中添加 reasonix 分支 ---

# 在 is_detected() 中添加：
#   reasonix)    detect_reasonix    ;;

# 在 tool_label() 中添加：
#   reasonix)    tool_label_reasonix ;;

# 在 install_tool() 中添加：
#   reasonix)    install_reasonix   ;;

# 在 ALL_TOOLS 数组末尾添加 "reasonix"
