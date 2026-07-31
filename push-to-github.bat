@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ========================================
echo  Push PUBLIC repo to github.com/lxd666
echo  https://github.com/lxd666/LXD-ChatBox-Showcase
echo ========================================
echo.
echo Browser MUST be logged in as: lxd666
echo Create Token: https://github.com/settings/tokens
echo   classic + check [repo] and [read:org]
echo.
pause
set /p T=Paste Token: 
if "%T%"=="" exit /b 1
where gh >nul 2>&1 || (echo install GitHub CLI first & pause & exit /b 1)
where git >nul 2>&1 || (echo install Git first & pause & exit /b 1)
gh auth logout -h github.com 2>nul
echo %T%| gh auth login -h github.com --with-token
if errorlevel 1 (echo login failed & pause & exit /b 1)
gh auth setup-git
for /f "delims=" %%u in ('gh api user -q .login') do set U=%%u
echo Logged in: %U%
if /I not "%U%"=="lxd666" (
  echo ERROR: account is %U%, need lxd666
  echo Recreate Token while logged in as lxd666
  pause
  exit /b 1
)
if not exist .git (git init & git branch -M main)
git add -A
git -c user.name=lxd666 -c user.email=lxd666@users.noreply.github.com diff --cached --quiet || git -c user.name=lxd666 -c user.email=lxd666@users.noreply.github.com commit -m "Public showcase docs"
git remote remove origin 2>nul
gh repo create LXD-ChatBox-Showcase --public --source=. --remote=origin --push -d "LXD-ChatBox showcase (README only)"
if errorlevel 1 (
  git remote add origin https://github.com/lxd666/LXD-ChatBox-Showcase.git
  git push -u origin main
)
echo Done: https://github.com/lxd666/LXD-ChatBox-Showcase
pause
