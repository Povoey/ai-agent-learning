@echo off
cd /d "%~dp0"
echo Uploading to GitHub...
git add .
git commit -m "auto update %date% %time%"
git push
echo.
if errorlevel 1 (
  echo Push failed. Check your GitHub repo URL and login.
) else (
  echo Done.
)
pause
