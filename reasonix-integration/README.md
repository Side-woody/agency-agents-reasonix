# Reasonix Agent 集成说明

## 概述

[Reasonix](https://reasonix.dev) 是一款 AI 编程 Agent 框架，支持自定义技能系统。
本集成将 agency-agents-zh 的 266 个 AI 专家角色转换为 Reasonix 技能格式（`SKILL.md`），即装即用。

## 快速安装

```bash
# 1. 转换格式
./scripts/convert.sh --tool reasonix

# 2. 安装到 Reasonix
./scripts/install.sh --tool reasonix

# 3. 确保路径已配置
# 编辑 config.toml，在 [skills] 下添加：
# [skills]
# paths = ["path/to/installed/skills"]
```

## 技能格式

每个智能体转换为 `<slug>/SKILL.md`：

```text
reasonix/
  engineering-frontend-developer/
    SKILL.md
  marketing-xiaohongshu-operator/
    SKILL.md
  ...
```

### SKILL.md 格式

```yaml
---
name: engineering-frontend-developer
description: 精通现代 Web 技术、React/Vue/Angular 框架、UI 实现和性能优化的前端开发专家
---
# 正文内容...
```

## 在 Reasonix 中使用

安装后，Reasonix 会自动扫描技能目录。使用时自然语言描述任务即可：

```
帮我审查这段代码的性能问题
→ Reasonix 自动匹配 engineering-code-reviewer 或 engineering-frontend-developer
```

也可以手动指定技能：
```
使用 marketing-xiaohongshu-operator 技能，帮我写一篇种草笔记
```

## 注意事项

- **精选安装**：266 个技能全量安装可能稀释匹配准确度，建议只装 10-30 个常用技能
- **技能目录**：确保技能目录已加入 `config.toml` 的 `[skills].paths`
- **重启生效**：安装后重启 Reasonix 会话使新技能生效
