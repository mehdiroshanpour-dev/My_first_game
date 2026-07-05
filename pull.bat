@echo off
REM ویندوز: روی این فایل دابل‌کلیک کن تا آخرین تغییرات از GitHub گرفته بشه.
echo ============================================
echo   Getting latest changes from GitHub...
echo ============================================
git checkout claude/blasphemous-game-dev-w9r3bu
git pull origin claude/blasphemous-game-dev-w9r3bu
echo.
echo   Done! Now switch to Godot and press F5.
echo ============================================
pause
