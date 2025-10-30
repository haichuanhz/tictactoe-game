@echo off
chcp 65001 >nul
echo 🔍 Docker 配置测试
echo ==================

:: 检查 Docker 文件
echo 检查必要文件...
if not exist "..\docker\Dockerfile" (
    echo ❌ Dockerfile 不存在
    goto :error
)
echo ✅ Dockerfile

if not exist "..\docker\docker-compose.yml" (
    echo ❌ docker-compose.yml 不存在
    goto :error
)
echo ✅ docker-compose.yml

if not exist "..\docker\nginx.conf" (
    echo ❌ nginx.conf 不存在
    goto :error
)
echo ✅ nginx.conf

if not exist "..\index.html" (
    echo ❌ index.html 不存在
    goto :error
)
echo ✅ index.html

:: 检查 Docker 环境
echo.
echo 检查 Docker 环境...
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker 未安装
    goto :error
)
echo ✅ Docker 已安装

docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker 服务未启动
    goto :error
)
echo ✅ Docker 服务运行中

:: 验证 Docker Compose 配置
echo.
echo 验证 Docker Compose 配置...
cd ..\
docker-compose -f docker/docker-compose.yml config >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker Compose 配置有误
    goto :error
)
echo ✅ Docker Compose 配置正确

:: 检查端口占用
echo.
echo 检查端口 8080...
netstat -ano | findstr :8080 >nul 2>&1
if %errorlevel% equ 0 (
    echo ⚠️ 端口 8080 已被占用，部署时可能冲突
) else (
    echo ✅ 端口 8080 可用
)

echo.
echo ========================================
echo 🎉 配置检查完成！
echo ========================================
echo.
echo 所有检查都通过，可以执行部署：
echo   scripts\deploy.bat
echo.
goto :end

:error
echo.
echo ❌ 检查失败，请解决上述问题后重试
echo.

:end
pause