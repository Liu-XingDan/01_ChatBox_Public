@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Publish PUBLIC showcase repo (README + images only)
echo Account: https://github.com/lxd666
echo.
echo Prepare a classic GitHub Token with "repo" scope, then continue...
pause >nul
set /p GH_TOKEN_INPUT=Paste Token then Enter: 
if "%GH_TOKEN_INPUT%"=="" (echo cancelled & pause & exit /b 1)
where git >nul 2>&1 || (echo git missing & pause & exit /b 1)
where gh >nul 2>&1 || (echo gh missing & pause & exit /b 1)
echo %GH_TOKEN_INPUT%| gh auth login --hostname github.com --with-token
if errorlevel 1 (echo login failed & pause & exit /b 1)
gh auth setup-git
if not exist .git (git init & git branch -M main)
git add -A
git -c user.name=lxd666 -c user.email=lxd666@users.noreply.github.com commit -m "Public showcase: README, screenshot, architecture."
gh repo create LXD-ChatBox-Showcase --public --source=. --remote=origin --push --description "LXD-ChatBox public showcase (docs only, no source)"
if errorlevel 1 (
  git remote remove origin 2>nul
  git remote add origin https://github.com/lxd666/LXD-ChatBox-Showcase.git
  git push -u origin main
)
echo.
echo Done: https://github.com/lxd666/LXD-ChatBox-Showcase
pause
