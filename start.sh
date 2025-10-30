#!/bin/bash

# 设置颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_message() {
    echo -e "${2}${1}${NC}"
}

print_message "🎮 井字棋游戏 - 快速启动" $BLUE
print_message "=====================" $BLUE
echo

echo "选择启动方式:"
echo "[1] 本地运行 (浏览器打开 index.html)"
echo "[2] Docker 部署"
echo "[3] 测试 Docker 环境"
echo "[4] 停止 Docker 服务"
echo

read -p "请选择 [1-4]: " choice

case $choice in
    1)
        echo
        print_message "🌐 本地运行模式" $GREEN
        print_message "正在打开浏览器..." $YELLOW
        if command -v xdg-open &> /dev/null; then
            xdg-open index.html
        elif command -v open &> /dev/null; then
            open index.html
        else
            print_message "请手动打开浏览器访问 index.html" $YELLOW
        fi
        ;;
    2)
        echo
        print_message "🐳 Docker 部署模式" $GREEN
        chmod +x scripts/deploy.sh
        ./scripts/deploy.sh
        ;;
    3)
        echo
        print_message "🔍 测试 Docker 环境" $GREEN
        # Linux 版本的测试脚本需要创建
        print_message "Docker 测试功能开发中..." $YELLOW
        ;;
    4)
        echo
        print_message "🛑 停止 Docker 服务" $GREEN
        cd ..
        docker-compose -f docker/docker-compose.yml down
        ;;
    *)
        print_message "❌ 无效选择" $RED
        ;;
esac

echo