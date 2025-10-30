#!/usr/bin/env bash
# 跨平台快速部署脚本

set -e

echo "🎮 井字棋游戏 - 快速部署"
echo "========================"

# 检测操作系统
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    echo "检测到 Windows 系统，启动 deploy.bat..."
    cmd //c deploy.bat
    exit 0
fi

# 检查 Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker 未安装，请先安装 Docker"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose 未安装，请先安装 Docker Compose"
    exit 1
fi

# 构建并启动
echo "🏗️ 构建镜像并启动服务..."
docker-compose up -d --build

echo "✅ 部署完成！"
echo "🌐 访问地址: http://localhost:8080"