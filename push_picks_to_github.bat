@echo off
title Push ValyrianPicks to GitHub Pages
echo ==========================================
echo   Publishing ValyrianPicks to GitHub
echo ==========================================
echo.
if not exist ".git" (
    git init
    git branch -M main
)
git add .
git commit -m "" --allow-empty-message
echo.
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    git remote add origin https://github.com/valyriancipher/picks.git
)
git push -u origin main --force
echo.
echo Done! Live at: https://valyriancipher.github.io/picks/
pause
