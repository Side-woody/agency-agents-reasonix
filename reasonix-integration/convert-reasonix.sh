# ============================================================
# Reasonix Agent 适配 — 需要合并到 scripts/convert.sh
# ============================================================
# 将此代码块插入 convert.sh 中。
#
# 需要在以下位置做改动：
# 1. 在 run_conversions() 的 case 语句中加 reasonix 分支
# 2. 在 valid_tools 数组中加 "reasonix"
# 3. 在 tools_to_run 默认列表（tool=="all"）中加 "reasonix"
# 4. 在 usage() 注释中加 reasonix 说明行
# ============================================================

# --- Reasonix 转换器 ---
# Reasonix 技能格式：<slug>/SKILL.md (Markdown + YAML frontmatter)
# 技能目录配置在 config.toml 的 [skills].paths 中
# 参考：https://reasonix.dev/docs/skills

convert_reasonix() {
  local file="$1"
  local name description slug outdir outfile body

  name="$(get_field "name" "$file")"
  description="$(get_field "description" "$file")"
  slug="$(slugify_from_file "$file")"
  body="$(get_body "$file")"

  outdir="$OUT_DIR/reasonix/$slug"
  outfile="$outdir/SKILL.md"
  mkdir -p "$outdir"

  # Reasonix SKILL.md 格式：简化的 YAML frontmatter + Markdown 正文
  cat > "$outfile" <<SKILLEOF
---
name: ${slug}
description: ${description}
---
${body}
SKILLEOF
}
