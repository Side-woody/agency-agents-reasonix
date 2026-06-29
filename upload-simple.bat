@echo off
chcp 65001 >nul
title 上传到 GitHub - agency-agents-reasonix

echo ============================================
echo   一键上传到 GitHub
echo   Side-woody/agency-agents-reasonix
echo ============================================
echo.

set PATH=D:\Git\cmd;%PATH%
cd /d "C:\Users\30241\AppData\Roaming\reasonix\global-workspace\agency-agents-reasonix"

echo 正在推送到 GitHub，请稍候...
echo （会弹出 GitHub 登录窗口，按提示登录即可）
echo.

:: 先清空可能旧的远程地址
git remote remove origin 2>nul

:: 添加远程仓库
git remote add origin https://github.com/Side-woody/agency-agents-reasonix.git

:: 推送到 GitHub（会弹窗让你登录）
git push -u origin main

echo.
echo ===== 完成！=====
echo 仓库地址: https://github.com/Side-woody/agency-agents-reasonix
echo.
pause
