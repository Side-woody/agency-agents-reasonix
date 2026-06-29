# Git upload script for agency-agents-reasonix
# 使用方法：
# 1. 打开 https://github.com/new
# 2. 仓库名填：agency-agents-reasonix
# 3. 选择 Private（私密）
# 4. 不要勾选任何初始化选项
# 5. 点 "Create repository"
# 6. 复制下面整段代码，粘贴到 PowerShell 运行

$repoDir = "C:\Users\30241\AppData\Roaming\reasonix\global-workspace\agency-agents-reasonix"
Set-Location $repoDir

# ==== 在这里填写你的 GitHub 用户名 ====
$YOUR_USERNAME = Read-Host "请输入你的 GitHub 用户名"

# ==== 创建 .gitignore ====
@"
# Reasonix skill files
.DS_Store
Thumbs.db
*.log
"@ | Out-File -FilePath ".gitignore" -Encoding UTF8

# ==== 添加所有文件并提交 ====
git add -A
git commit -m "Initial commit: 251 Reasonix skills from agency-agents-zh"

# ==== 添加远程仓库并推送 ====
git remote add origin "https://github.com/$YOUR_USERNAME/agency-agents-reasonix.git"
git branch -M main
git push -u origin main

Write-Host "`n===== 上传完成！=====" -ForegroundColor Green
Write-Host "仓库地址: https://github.com/$YOUR_USERNAME/agency-agents-reasonix" -ForegroundColor Cyan
