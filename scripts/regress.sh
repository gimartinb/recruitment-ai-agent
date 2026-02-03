#!/bin/bash

################################################################################
# RECRUITMENT AI AGENT - MASTER REGRESSION SCRIPT
# Runs full workflow: health check -> fake data -> tests -> report
# Usage: ./scripts/regress.sh
# Exit code: 0 on success, 1 on failure
################################################################################

set -e

# Get PROJECT_ROOT from script location
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/.." && pwd )"

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  RECRUITMENT AI AGENT - FULL REGRESSION SUITE               ║"
echo "║  Version 9.0                                                  ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Create artifacts directory
ARTIFACTS_DIR="$PROJECT_ROOT/artifacts"
mkdir -p "$ARTIFACTS_DIR"

# Configuration
FAILED=0

# Step 1: Health Check
echo "Step 1️⃣: Health Check"
echo "─────────────────────────────────────────────────────────────────"
if bash "$SCRIPT_DIR/healthcheck.sh"; then
    echo "✅ Health check passed"
else
    echo "❌ Health check failed"
    FAILED=1
fi
echo ""

# Step 2: Generate Fake Data
echo "Step 2️⃣: Generate Fake Test Data"
echo "─────────────────────────────────────────────────────────────────"
if python3 "$SCRIPT_DIR/generate_fake_data.py"; then
    echo "✅ Fake data generated"
else
    echo "❌ Failed to generate fake data"
    FAILED=1
fi
echo ""

# Step 3: Run Regression Tests
echo "Step 3️⃣: Run Regression Tests"
echo "─────────────────────────────────────────────────────────────────"
if bash "$SCRIPT_DIR/run_regression.sh"; then
    echo "✅ Regression tests passed"
else
    echo "❌ Regression tests failed"
    FAILED=1
fi
echo ""

# Step 4: Generate Report
echo "Step 4️⃣: Generate Test Report"
echo "─────────────────────────────────────────────────────────────────"
if python3 "$SCRIPT_DIR/generate_report.py"; then
    echo "✅ Report generated"
else
    echo "❌ Failed to generate report"
    FAILED=1
fi
echo ""

# Summary
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  REGRESSION SUITE COMPLETE                                    ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

if [ $FAILED -eq 0 ]; then
    echo "✅ All steps completed successfully"
    echo ""
    echo "Artifacts:"
    echo "  Health Check: $ARTIFACTS_DIR/healthcheck.json"
    echo "  Test Logs:    $ARTIFACTS_DIR/logs/"
    echo "  Test Results: $ARTIFACTS_DIR/results/junit.xml"
    echo "  Report:       $ARTIFACTS_DIR/report/index.html"
    echo ""
    echo "View Report:"
    REPORT_URL=$(python3 -c "import os; print(os.path.abspath('$PROJECT_ROOT/artifacts/report/index.html'))")
    echo "  File: file://$REPORT_URL"
    echo "  Server: http://localhost:8080 (run: bash scripts/serve_report.sh)"
    echo ""
    exit 0
else
    echo "❌ Some steps failed - see output above"
    exit 1
fi

