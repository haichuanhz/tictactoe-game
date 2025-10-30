#!/bin/bash

# 设置颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_message() {
    echo -e "${2}${1}${NC}"
}

print_message "========================================" $BLUE
print_message "🎮 井字棋游戏 Docker 部署脚本" $BLUE
print_message "========================================" $BLUE
echo

# 检查Docker是否安装
if ! command -v docker &> /dev/null; then
    print_message "❌ 错误: Docker 未安装" $RED
    print_message "请先安装 Docker: https://docs.docker.com/get-docker/" $YELLOW
    exit 1
fi

print_message "✅ Docker 已安装" $GREEN

# 检查Docker Compose是否安装
if ! command -v docker-compose &> /dev/null; then
    print_message "❌ 错误: Docker Compose 未安装" $RED
    print_message "请先安装 Docker Compose: https://docs.docker.com/compose/install/" $YELLOW
    exit 1
fi

print_message "✅ Docker Compose 已安装" $GREEN

# 检查Docker是否运行
if ! docker info &> /dev/null; then
    print_message "❌ 错误: Docker 服务未启动" $RED
    print_message "请启动 Docker 服务然后重试" $YELLOW
    exit 1
fi

print_message "✅ Docker 服务正在运行" $GREEN

# 停止并删除现有容器（如果存在）
echo
print_message "🔄 清理现有容器..." $YELLOW
cd ..
docker-compose -f docker/docker-compose.yml down 2>/dev/null
docker container stop jinggame-app 2>/dev/null
docker container rm jinggame-app 2>/dev/null

# 询问是否重新构建镜像
echo
read -p "是否重新构建镜像？[y/N]: " rebuild
if [[ $rebuild =~ ^[Yy]$ ]]; then
    print_message "🗑️ 删除旧镜像..." $YELLOW
    docker image rm jinggame-jinggame 2>/dev/null
fi

# 构建并启动容器
echo
print_message "🏗️ 构建 Docker 镜像..." $YELLOW
docker-compose -f docker/docker-compose.yml build

if [ $? -ne 0 ]; then
    print_message "❌ 镜像构建失败" $RED
    exit 1
fi

print_message "✅ 镜像构建成功" $GREEN

echo
print_message "🚀 启动容器..." $YELLOW
docker-compose -f docker/docker-compose.yml up -d

if [ $? -ne 0 ]; then
    print_message "❌ 容器启动失败" $RED
    exit 1
fi

print_message "✅ 容器启动成功" $GREEN

# 等待服务启动
echo
print_message "⏳ 等待服务启动..." $YELLOW
sleep 3

# 检查容器状态
docker-compose -f docker/docker-compose.yml ps

# 显示访问信息
echo
print_message "========================================" $BLUE
print_message "🎉 部署完成！" $GREEN
print_message "========================================" $BLUE
echo
print_message "🌐 访问地址: http://localhost:8080" $GREEN
print_message "📊 容器状态: docker-compose ps" $BLUE
print_message "📋 查看日志: docker-compose logs -f" $BLUE
print_message "🛑 停止服务: docker-compose down" $BLUE
echo

# 询问是否打开浏览器
read -p "是否打开浏览器？[Y/n]: " open_browser
if [[ ! $open_browser =~ ^[Nn]$ ]]; then
    if command -v xdg-open &> /dev/null; then
        xdg-open http://localhost:8080
    elif command -v open &> /dev/null; then
        open http://localhost:8080
    else
        print_message "请手动打开浏览器访问: http://localhost:8080" $YELLOW
    fi
fi

echo
print_message "📝 常用命令:" $BLUE
echo "  查看容器状态: docker-compose -f docker/docker-compose.yml ps"
echo "  查看日志:     docker-compose -f docker/docker-compose.yml logs -f"
echo "  重启容器:     docker-compose -f docker/docker-compose.yml restart"
echo "  停止服务:     docker-compose -f docker/docker-compose.yml down"
echo "  进入容器:     docker exec -it jinggame-app /bin/sh"
echo