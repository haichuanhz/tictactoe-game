@echo off
chcp 65001 >nul
echo 🎮 井字棋游戏 - 快速启动
echo =====================

echo 选择启动方式:
echo [1] 本地运行 (浏览器打开 index.html)
echo [2] Docker 部署
echo [3] 测试 Docker 环境
echo [4] 停止 Docker 服务
echo.

set /p choice="请选择 [1-4]: "

if "%choice%"=="1" goto :local
if "%choice%"=="2" goto :docker
if "%choice%"=="3" goto :test
if "%choice%"=="4" goto :stop
goto :invalid

:local
echo.
echo 🌐 本地运行模式
echo 正在打开浏览器...
start index.html
goto :end

:docker
echo.
echo 🐳 Docker 部署模式
call scripts\deploy.bat
goto :end

:test
echo.
echo 🔍 测试 Docker 环境
call scripts\test-docker.bat
goto :end

:stop
echo.
echo 🛑 停止 Docker 服务
call scripts\stop-docker.bat
goto :end

:invalid
echo ❌ 无效选择

:end
echo.
pause