@echo off
title Auto GitHub Push
color 0a

cd /d "%~dp0"

set repo=https://github.com/NebulaServicesA/swz.git

if not exist ".git" (
    git init
)

git branch -M main

git remote remove origin >nul 2>&1
git remote add origin %repo%

git add .

git commit -m "auto update"

git push -u origin main

echo.
echo Done.
pause