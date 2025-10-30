#!/bin/bash

echo "🚀 GitHub 推送脚本"
echo ""
echo "使用方法:"
echo "1. 先在GitHub上创建名为 'tictactoe-game' 的空仓库"
echo "2. 运行此脚本时输入你的GitHub用户名"
echo ""

read -p "请输入你的GitHub用户名: " username

if [ -z "$username" ]; then
    echo "错误: 用户名不能为空!"
    exit 1
fi

echo ""
echo "正在连接到 GitHub..."
git remote add origin https://github.com/$username/tictactoe-game.git

echo "设置主分支为 main..."
git branch -M main

echo "推送代码到 GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 成功推送到 GitHub!"
    echo "🌐 仓库地址: https://github.com/$username/tictactoe-game"
    echo "🎮 在线游戏: https://$username.github.io/tictactoe-game"
    echo ""
    echo "💡 提示: 可以在仓库设置中启用 GitHub Pages 来在线部署游戏"
else
    echo ""
    echo "❌ 推送失败，请检查:"
    echo "1. GitHub用户名是否正确"
    echo "2. 是否已在GitHub上创建 'tictactoe-game' 仓库"
    echo "3. 是否有权限访问该仓库"
fi

echo ""
read -p "按Enter键退出..."