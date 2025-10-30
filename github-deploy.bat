@echo off
chcp 65001 >nul
color 0A
cls
echo.
echo        ================================================
echo           TicTacToe Game - GitHub Deploy Tool
echo        ================================================
echo                     井字棋游戏 - GitHub部署工具
echo        ================================================
echo.
echo [1] English Version (英文版本)
echo [2] Chinese Version (中文版本)
echo [3] PowerShell Version (PowerShell版本)
echo [4] Manual Instructions (手动操作说明)
echo [5] Exit (退出)
echo.
set /p choice="Please select / 请选择 (1-5): "

if "%choice%"=="1" goto english
if "%choice%"=="2" goto chinese
if "%choice%"=="3" goto powershell
if "%choice%"=="4" goto manual
if "%choice%"=="5" goto exit
goto invalid

:english
cls
echo.
echo ==============================================
echo    GitHub Push Script - TicTacToe Game
echo ==============================================
echo.
echo Instructions:
echo 1. Create an empty 'tictactoe-game' repository on GitHub first
echo 2. Enter your GitHub username when prompted
echo.
set /p username="Enter your GitHub username: "
if "%username%"=="" (
    echo Error: Username cannot be empty!
    pause
    goto menu
)
goto push

:chinese
cls
echo.
echo ==============================================
echo      GitHub 推送脚本 - 井字棋游戏
echo ==============================================
echo.
echo 使用说明：
echo 1. 先在GitHub上创建名为 'tictactoe-game' 的空仓库
echo 2. 输入你的GitHub用户名
echo.
set /p username="请输入GitHub用户名: "
if "%username%"=="" (
    echo 错误：用户名不能为空！
    pause
    goto menu
)
goto push

:powershell
cls
echo Launching PowerShell version...
echo 启动PowerShell版本...
powershell -ExecutionPolicy Bypass -File "push-to-github.ps1"
pause
goto menu

:manual
cls
echo.
echo ==============================================
echo         Manual Instructions / 手动操作说明
echo ==============================================
echo.
echo 1. Create repository on GitHub / 在GitHub创建仓库:
echo    https://github.com/new
echo    Repository name: tictactoe-game
echo.
echo 2. Run these commands / 运行以下命令:
echo    git remote add origin https://github.com/YOUR_USERNAME/tictactoe-game.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 3. Replace YOUR_USERNAME with your actual GitHub username
echo    将 YOUR_USERNAME 替换为你的实际GitHub用户名
echo.
pause
goto menu

:push
echo.
echo Connecting to GitHub... / 连接GitHub中...

REM 先检查远程仓库是否已存在
git remote get-url origin >nul 2>&1
if %errorlevel% equ 0 (
    echo Remote origin already exists, updating URL... / 远程仓库已存在，更新URL...
    git remote set-url origin https://github.com/%username%/tictactoe-game.git
) else (
    echo Adding remote origin... / 添加远程仓库...
    git remote add origin https://github.com/%username%/tictactoe-game.git
)

echo Setting main branch... / 设置主分支...
git branch -M main

echo Pushing code... / 推送代码中...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ===============================================
    echo   SUCCESS! / 成功！
    echo ===============================================
    echo Repository / 仓库: https://github.com/%username%/tictactoe-game
    echo Online Game / 在线游戏: https://%username%.github.io/tictactoe-game
    echo.
    echo Enable GitHub Pages in settings to deploy online
    echo 在设置中启用 GitHub Pages 来在线部署
) else (
    echo.
    echo ===============================================
    echo   FAILED / 失败
    echo ===============================================
    echo Check: 1. Username correct? / 用户名正确？
    echo        2. Repository created? / 仓库已创建？
    echo        3. Network connection? / 网络连接？
)
echo.
pause
goto menu

:invalid
echo Invalid choice / 无效选择
pause
goto menu

:exit
echo Goodbye! / 再见！
exit /b 0

:menu
cls
goto start