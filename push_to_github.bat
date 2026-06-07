@echo off
echo ================================================
echo  JobMate — Push to GitHub
echo ================================================
echo.

cd /d "%~dp0"

echo [1/5] Initializing git repository...
git init

echo.
echo [2/5] Writing .gitignore...
(
echo venv/
echo __pycache__/
echo *.pyc
echo .env
echo *.log
echo .DS_Store
echo node_modules/
) > .gitignore

echo.
echo [3/5] Staging all files...
git add .
git status

echo.
echo [4/5] Committing...
git commit -m "Initial commit: JobMate AI job application assistant"

echo.
echo [5/5] Pushing to GitHub...
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/Rolly-M/JobMate.git
git push -u origin main

echo.
if %ERRORLEVEL% == 0 (
    echo ================================================
    echo  SUCCESS — JobMate pushed to GitHub!
    echo  https://github.com/Rolly-M/JobMate
    echo ================================================
) else (
    echo ================================================
    echo  Push failed. Common fixes:
    echo.
    echo  1. GitHub asked for a password?
    echo     Use a Personal Access Token, not your password.
    echo     Get one at: https://github.com/settings/tokens
    echo     Select scope: repo (full control)
    echo.
    echo  2. Repo doesn't exist yet?
    echo     Create it at https://github.com/new
    echo     Name it exactly: JobMate
    echo     Leave it EMPTY (no README, no .gitignore)
    echo     Then run this script again.
    echo ================================================
)

echo.
pause
