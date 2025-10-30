@echo off
chcp 65001 >nul
echo ========================================
echo 🎮 井字棋游戏 Docker 部署脚本
echo ========================================
echo.

:: 检查Docker是否安装
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误: Docker 未安装或未启动
    echo 请先安装 Docker Desktop: https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

echo ✅ Docker 已安装

:: 检查Docker是否运行
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误: Docker 服务未启动
    echo 请启动 Docker Desktop 然后重试
    pause
    exit /b 1
)

echo ✅ Docker 服务正在运行

:: 停止并删除现有容器（如果存在）
echo.
echo 🔄 清理现有容器...
cd ..\
docker-compose -f docker/docker-compose.yml down 2>nul
docker container stop jinggame-app 2>nul
docker container rm jinggame-app 2>nul

:: 删除旧镜像（可选）
set /p rebuild="是否重新构建镜像？[y/N]: "
if /i "%rebuild%"=="y" (
    echo 🗑️ 删除旧镜像...
    docker image rm jinggame-jinggame 2>nul
)

:: 构建并启动容器
echo.
echo 🏗️ 构建 Docker 镜像...
cd ..\
docker-compose -f docker/docker-compose.yml build

if %errorlevel% neq 0 (
    echo ❌ 镜像构建失败
    pause
    exit /b 1
)

echo ✅ 镜像构建成功

echo.
echo 🚀 启动容器...
docker-compose -f docker/docker-compose.yml up -d

if %errorlevel% neq 0 (
    echo ❌ 容器启动失败
    pause
    exit /b 1
)

echo ✅ 容器启动成功

:: 等待服务启动
echo.
echo ⏳ 等待服务启动...
timeout /t 3 /nobreak >nul

:: 检查容器状态
docker-compose -f docker/docker-compose.yml ps

:: 显示访问信息
echo.
echo ========================================
echo 🎉 部署完成！
echo ========================================
echo.
echo 🌐 访问地址: http://localhost:8080
echo 📊 容器状态: docker-compose ps
echo 📋 查看日志: docker-compose logs -f
echo 🛑 停止服务: docker-compose down
echo.

:: 询问是否打开浏览器
set /p open="是否打开浏览器？[Y/n]: "
if /i not "%open%"=="n" (
    start http://localhost:8080
)

echo.
echo 📝 常用命令:
echo   查看容器状态: docker-compose -f docker/docker-compose.yml ps
echo   查看日志:     docker-compose -f docker/docker-compose.yml logs -f
echo   重启容器:     docker-compose -f docker/docker-compose.yml restart
echo   停止服务:     docker-compose -f docker/docker-compose.yml down
echo   进入容器:     docker exec -it jinggame-app /bin/sh
echo.
pause