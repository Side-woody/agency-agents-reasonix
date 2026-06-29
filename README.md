# agency-agents-reasonix

🎭 **251 个 AI 专家角色** — 从 agency-agents-zh 转换到 Reasonix 技能格式

一键将 266 个 AI 智能体（覆盖工程/设计/营销/金融等 20 个部门）转换为 Reasonix Agent 可直接使用的 `SKILL.md` 技能文件。

## 目录结构

```
├── skills/                      # 251 个 Reasonix 技能
│   ├── engineering-frontend-developer/
│   │   └── SKILL.md
│   ├── marketing-xiaohongshu-operator/
│   │   └── SKILL.md
│   └── ...
├── scripts/
│   └── agency-agents-reasonix-installer.ps1   # 一键安装脚本
├── reasonix-integration/        # 集成脚本，可合并回上游仓库
│   ├── convert-reasonix.sh
│   ├── install-reasonix.sh
│   └── README.md
└── README.md
```

## 安装到本地 Reasonix

方法一：直接将 `skills/` 目录的路径加入 Reasonix 配置：

```toml
[skills]
paths = ["D:/path/to/agency-agents-reasonix/skills"]
```

方法二：运行安装脚本将技能复制到 Reasonix 默认目录。

## 在 Reasonix 中使用

自然语言激活即可：

```
帮我审查这段代码 → 自动匹配 engineering-code-reviewer
写一篇小红书笔记 → 自动匹配 marketing-xiaohongshu-operator
设计一个 REST API → 自动匹配 engineering-backend-architect
```

## 来源

基于 [jnMetaCode/agency-agents-zh](https://github.com/jnMetaCode/agency-agents-zh) 转换（MIT 协议）
