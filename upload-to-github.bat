@echo off
chcp 65001 >nul
echo ===================================================
echo   agency-agents-reasonix - GitHub 上传工具
echo ===================================================
echo.
echo 步骤 1: 请用浏览器打开 https://github.com/new
echo.
echo 在页面上填写：
echo   - 仓库名: agency-agents-reasonix
echo   - 描述: (随便填)
echo   - 选择: Private（私密）
echo   - 不要勾选任何选项（README、.gitignore、License 都不要勾）
echo   - 点绿色按钮 "Create repository"
echo.
pause
echo.
echo 步骤 2: 输入你的 GitHub 用户名
echo （就是 https://github.com/ 后面那个名字）
set /p USERNAME="GitHub 用户名: "
echo.
echo 正在上传，请稍候...
echo.

set PATH=D:\Git\cmd;%PATH%
cd /d "C:\Users\30241\AppData\Roaming\reasonix\global-workspace\agency-agents-reasonix"

git add -A
git commit -m "Initial commit: 251 Reasonix skills"
git remote add origin https://github.com/%USERNAME%/agency-agents-reasonix.git
git branch -M main
git push -u origin main

echo.
echo ===== 上传完成！=====
echo 仓库地址: https://github.com/%USERNAME%/agency-agents-reasonix
echo.
pause
