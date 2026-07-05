#!/usr/bin/env bash
# Mac/Linux: این فایل را اجرا کن (bash pull.sh) تا آخرین تغییرات از GitHub گرفته شود.
echo "============================================"
echo "  Getting latest changes from GitHub..."
echo "============================================"
git checkout claude/blasphemous-game-dev-w9r3bu
git pull origin claude/blasphemous-game-dev-w9r3bu
echo ""
echo "  Done! Now switch to Godot and press F5."
echo "============================================"
