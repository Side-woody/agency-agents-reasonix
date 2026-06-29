# ============================================================
# README.md 改动 — 在现有工具列表中加入 Reasonix
# ============================================================

# 改动 1：快速开始章节 — 在工具列表中加入 reasonix
#
# 在 ./scripts/install.sh --tool qoder 后面加一行：

./scripts/install.sh --tool reasonix      # Reasonix Agent

# 改动 2：工具支持表中加一行
#
# 在 Qoder 行后面加：

| **Reasonix** | `.reasonix/skills/` 或 `~/.reasonix/skills/` | 项目级/全局，需转换 |

# 改动 3：README 末尾加 Reasonix 安装说明（仿照 Qoder 格式）
#
# 新增一个折叠块 <details><summary><strong>Reasonix</strong></summary> ... </details>

"""

<details>
<summary><strong>Reasonix</strong></summary>

Reasonix 是一款 AI 编程 Agent 框架，支持自定义技能系统。每个智能体转换为 `<slug>/SKILL.md` 文件。

```bash
./scripts/convert.sh --tool reasonix
./scripts/install.sh --tool reasonix
```

在 Reasonix 中自动激活，或手动引用技能名称。

> 提示：确保技能目录已加入 config.toml 的 `[skills].paths`。
</details>
"""

# 改动 4：README 顶部的 "支持 18 种" 改成 "支持 19 种"
# 改动 5：README 底部的 "18 种工具支持" 改成 "19 种工具支持"
