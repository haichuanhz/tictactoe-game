@echo off
chcp 65001 >nul
echo ========================================
echo 🛑 井字棋游戏 Docker 清理脚本
echo ========================================
echo.

echo 当前容器状态:
cd ..\
docker-compose -f docker/docker-compose.yml ps 2>nul

echo.
set /p action="选择操作 [1:停止服务 2:完全清理 3:重启服务]: "

if "%action%"=="1" goto :stop
if "%action%"=="2" goto :cleanup
if "%action%"=="3" goto :restart
goto :invalid

:stop
echo.
echo 🛑 停止服务...
docker-compose -f docker/docker-compose.yml down
if %errorlevel% equ 0 (
    echo ✅ 服务已停止
) else (
    echo ❌ 停止服务失败
)
goto :end

:cleanup
echo.
echo 🗑️ 完全清理（删除容器、镜像、网络）...
docker-compose -f docker/docker-compose.yml down --rmi all --volumes --remove-orphans
if %errorlevel% equ 0 (
    echo ✅ 清理完成
) else (
    echo ❌ 清理失败
)
goto :end

:restart
echo.
echo 🔄 重启服务...
docker-compose -f docker/docker-compose.yml restart
if %errorlevel% equ 0 (
    echo ✅ 服务已重启
    echo 🌐 访问地址: http://localhost:8080
) else (
    echo ❌ 重启失败
)
goto :end

:invalid
echo ❌ 无效选择
goto :end

:end
echo.
pause