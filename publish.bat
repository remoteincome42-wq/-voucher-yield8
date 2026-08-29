@echo off
REM One-click publish to GitHub.
REM Just double-click this file and follow the prompts.

echo === Voucher Yield: Publish to GitHub ===
echo.
echo First, go to https://github.com/new and create a NEW, EMPTY repository
echo (don't check any of the "add a README / .gitignore / license" boxes).
echo.
set /p REPO_URL="Paste the repository URL GitHub gave you (e.g. https://github.com/you/voucher-yield.git): "

if "%REPO_URL%"=="" (
  echo No URL entered — stopping.
  pause
  exit /b 1
)

cd /d "%~dp0"

if not exist ".git" (
  git init
)

git add -A
git commit -m "Publish Voucher Yield"
git branch -M main
git remote remove origin 2>nul
git remote add origin %REPO_URL%

echo.
echo Pushing to GitHub — you may be asked to sign in.
echo If GitHub rejects a password, use a Personal Access Token instead:
echo GitHub -^> Settings -^> Developer settings -^> Personal access tokens
echo.

git push -u origin main

echo.
echo Done! Refresh your GitHub repo page to see the files.
pause
