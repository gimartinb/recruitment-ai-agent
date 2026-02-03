#!/bin/bash

################################################################################
# RECRUITMENT AI AGENT - SERVE REPORT SCRIPT
# Serves artifacts/report/ on localhost:8080
# Usage: bash scripts/serve_report.sh
# Exit code: 0 on success, 1 on failure
################################################################################

# Get PROJECT_ROOT from script location
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/.." && pwd )"

REPORT_DIR="$PROJECT_ROOT/artifacts/report"
PORT=8080

echo "================================"
echo "HTTP Report Server"
echo "================================"
echo "Directory: $REPORT_DIR"
echo "Port: $PORT"
echo "URL: http://localhost:$PORT"
echo ""

# Check if report directory exists
if [ ! -d "$REPORT_DIR" ]; then
    echo "❌ Report directory not found: $REPORT_DIR"
    echo "Generate report first: python3 scripts/generate_report.py"
    exit 1
fi

# Check if index.html exists
if [ ! -f "$REPORT_DIR/index.html" ]; then
    echo "❌ Report not found: $REPORT_DIR/index.html"
    echo "Generate report first: python3 scripts/generate_report.py"
    exit 1
fi

echo "✅ Starting HTTP server..."
echo "✅ Open: http://localhost:$PORT"
echo ""
echo "Press Ctrl+C to stop"
echo ""

# Use Python's built-in HTTP server
cd "$REPORT_DIR"
python3 -m http.server $PORT

