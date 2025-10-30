# -*- coding: utf-8 -*-
# PowerShell script for GitHub deployment

# 设置控制台编码为UTF-8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "    GitHub 推送脚本 - 井字棋游戏项目" -ForegroundColor Yellow
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "使用说明：" -ForegroundColor Green
Write-Host "1. 先在GitHub上创建名为 'tictactoe-game' 的空仓库" -ForegroundColor White
Write-Host "2. 运行此脚本时输入你的GitHub用户名" -ForegroundColor White
Write-Host ""

$username = Read-Host "请输入你的GitHub用户名"

if ([string]::IsNullOrWhiteSpace($username)) {
    Write-Host "错误：用户名不能为空！" -ForegroundColor Red
    Read-Host "按Enter键退出"
    exit 1
}

Write-Host ""
Write-Host "正在连接到 GitHub..." -ForegroundColor Yellow

try {
    # 检查远程仓库是否已存在
    $remoteExists = $false
    try {
        git remote get-url origin 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            $remoteExists = $true
        }
    } catch {
        $remoteExists = $false
    }
    
    if ($remoteExists) {
        Write-Host "远程仓库已存在，更新URL..." -ForegroundColor Yellow
        git remote set-url origin "https://github.com/$username/tictactoe-game.git"
    } else {
        Write-Host "添加远程仓库..." -ForegroundColor Yellow
        git remote add origin "https://github.com/$username/tictactoe-game.git"
    }
    
    # 设置主分支
    Write-Host "设置主分支为 main..." -ForegroundColor Yellow
    git branch -M main
    
    # 推送代码
    Write-Host "推送代码到 GitHub..." -ForegroundColor Yellow
    $pushResult = git push -u origin main 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "================================================" -ForegroundColor Green
        Write-Host "   ✅ 成功推送到 GitHub！" -ForegroundColor Green
        Write-Host "================================================" -ForegroundColor Green
        Write-Host "🌐 仓库地址: https://github.com/$username/tictactoe-game" -ForegroundColor Cyan
        Write-Host "🎮 在线游戏: https://$username.github.io/tictactoe-game" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "💡 提示：可以在仓库设置中启用 GitHub Pages 来在线部署游戏" -ForegroundColor Yellow
    } else {
        throw "Git push failed"
    }
} catch {
    Write-Host ""
    Write-Host "================================================" -ForegroundColor Red
    Write-Host "   ❌ 推送失败" -ForegroundColor Red
    Write-Host "================================================" -ForegroundColor Red
    Write-Host "请检查：" -ForegroundColor Yellow
    Write-Host "1. GitHub用户名是否正确？" -ForegroundColor White
    Write-Host "2. 是否已在GitHub上创建 'tictactoe-game' 仓库？" -ForegroundColor White
    Write-Host "3. 是否有权限访问该仓库？" -ForegroundColor White
    Write-Host "4. 网络连接是否正常？" -ForegroundColor White
    Write-Host ""
    Write-Host "详细错误信息：" -ForegroundColor Yellow
    Write-Host $Error[0] -ForegroundColor Red
}

Write-Host ""
Read-Host "按Enter键退出"