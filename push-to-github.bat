@echo off
chcp 65001 >nul
echo.
echo ==============================================
echo    GitHub Push Script - TicTacToe Game
echo ==============================================
echo.
echo Usage Instructions:
echo 1. First create an empty repository named 'tictactoe-game' on GitHub
echo 2. Enter your GitHub username when prompted
echo.

set /p username="Please enter your GitHub username: "
if "%username%"=="" (
    echo Error: Username cannot be empty!
    pause
    exit /b 1
)

echo.
echo Connecting to GitHub...

REM Check if remote origin already exists
git remote get-url origin >nul 2>&1
if %errorlevel% equ 0 (
    echo Remote origin already exists, updating URL...
    git remote set-url origin https://github.com/%username%/tictactoe-game.git
) else (
    echo Adding remote origin...
    git remote add origin https://github.com/%username%/tictactoe-game.git
)

echo Setting main branch...
git branch -M main

echo Pushing code to GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ===============================================
    echo   SUCCESS: Code pushed to GitHub!
    echo ===============================================
    echo Repository URL: https://github.com/%username%/tictactoe-game
    echo Online Game URL: https://%username%.github.io/tictactoe-game
    echo.
    echo Tips: You can enable GitHub Pages in repository settings 
    echo       to deploy the game online
) else (
    echo.
    echo ===============================================
    echo   FAILED: Push unsuccessful
    echo ===============================================
    echo Please check:
    echo 1. Is the GitHub username correct?
    echo 2. Have you created 'tictactoe-game' repository on GitHub?
    echo 3. Do you have access permissions to the repository?
)

echo.
pause