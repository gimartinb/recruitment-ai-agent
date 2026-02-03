#!/bin/bash
set -e

# Set project root
PROJECT_ROOT="/Users/gimartinb/repos/recruitment-ai-agent"
DATE=$(date +%Y%m%d)

BACKEND_SRC="${PROJECT_ROOT}/src/backend/recruitment-ai-agent.js"
FRONTEND_SRC="${PROJECT_ROOT}/public/index.html"

BACKEND_BACKUP="${PROJECT_ROOT}/src/backend/recruitment-ai-agent-BACKUP-${DATE}.js"
FRONTEND_BACKUP="${PROJECT_ROOT}/public/index-BACKUP-${DATE}.html"

echo "Creating backups..."

# Backup backend
if [ -f "$BACKEND_SRC" ]; then
  cp -p "$BACKEND_SRC" "$BACKEND_BACKUP"
  echo "Backend backup created: $BACKEND_BACKUP"
else
  echo "Backend file not found: $BACKEND_SRC"
fi

# Backup frontend
if [ -f "$FRONTEND_SRC" ]; then
  cp -p "$FRONTEND_SRC" "$FRONTEND_BACKUP"
  echo "Frontend backup created: $FRONTEND_BACKUP"
else
  echo "Frontend file not found: $FRONTEND_SRC"
fi

echo ""
echo "Verifying backups..."

ls -la "${PROJECT_ROOT}/src/backend/" | grep BACKUP || echo "No backend backups found"
ls -la "${PROJECT_ROOT}/public/" | grep BACKUP || echo "No frontend backups found"

echo "Done."
