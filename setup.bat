@echo off
REM Portfolio Tracker - Quick Setup Script (Windows)
REM This script helps you quickly deploy to GitHub Pages

echo ==========================================
echo   Portfolio Tracker - GitHub Setup
echo ==========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Git is not installed
    echo Please install Git first: https://git-scm.com/downloads
    pause
    exit /b 1
)

echo [OK] Git is installed
echo.

REM Get GitHub username
set /p github_username="Enter your GitHub username: "

if "%github_username%"=="" (
    echo Error: Username cannot be empty
    pause
    exit /b 1
)

REM Get repository name
set /p repo_name="Enter repository name (default: portfolio-tracker): "
if "%repo_name%"=="" set repo_name=portfolio-tracker

echo.
echo ==========================================
echo Configuration:
echo   GitHub Username: %github_username%
echo   Repository Name: %repo_name%
echo ==========================================
echo.

REM Confirm
set /p confirm="Is this correct? (y/n): "
if /i not "%confirm%"=="y" (
    echo Setup cancelled
    pause
    exit /b 0
)

echo.
echo Setting up Git repository...

REM Initialize git if not already
if not exist .git (
    git init
    echo [OK] Initialized Git repository
) else (
    echo [OK] Git repository already exists
)

REM Add all files
git add .
echo [OK] Added all files

REM Commit
git commit -m "Initial commit - Portfolio Tracker v1.0" >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Created initial commit
) else (
    echo [INFO] Files already committed
)

REM Rename branch to main
git branch -M main
echo [OK] Branch renamed to main

REM Add remote
git remote remove origin >nul 2>&1
git remote add origin https://github.com/%github_username%/%repo_name%.git
echo [OK] Added remote origin

echo.
echo ==========================================
echo Local setup complete!
echo ==========================================
echo.
echo Next steps:
echo.
echo 1. Create repository on GitHub:
echo    - Visit: https://github.com/new
echo    - Name: %repo_name%
echo    - Visibility: Public
echo    - Don't initialize with README
echo.
echo 2. Push to GitHub:
echo    - Run: git push -u origin main
echo.
echo 3. Enable GitHub Pages:
echo    - Visit: https://github.com/%github_username%/%repo_name%/settings/pages
echo    - Source: main branch
echo    - Save
echo.
echo 4. Your site will be live at:
echo    - https://%github_username%.github.io/%repo_name%/
echo.
echo ==========================================
echo.

set /p push_now="Would you like to push now? (y/n): "

if /i "%push_now%"=="y" (
    echo.
    echo Pushing to GitHub...
    git push -u origin main
    
    if %errorlevel% equ 0 (
        echo [OK] Successfully pushed to GitHub
        echo.
        echo Next: Enable GitHub Pages at:
        echo https://github.com/%github_username%/%repo_name%/settings/pages
    ) else (
        echo [ERROR] Failed to push
        echo.
        echo Possible reasons:
        echo 1. Repository doesn't exist on GitHub yet
        echo 2. Authentication failed (need Personal Access Token)
        echo 3. No internet connection
        echo.
        echo Create the repository first, then run:
        echo git push -u origin main
    )
) else (
    echo.
    echo When ready to push, run:
    echo git push -u origin main
)

echo.
echo ==========================================
echo For detailed help, see:
echo   docs\deployment-guide.md
echo ==========================================
echo.
pause
