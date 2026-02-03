#!/bin/bash

################################################################################
# RECRUITMENT AI AGENT - HEALTH CHECK SCRIPT
# Calls HTTP endpoints and writes results to artifacts/healthcheck.json
# Usage: bash scripts/healthcheck.sh
# Exit code: 0 on success, 1 on failure
################################################################################

set -e

# Get PROJECT_ROOT from script location
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/.." && pwd )"

# Create artifacts directory
ARTIFACTS_DIR="$PROJECT_ROOT/artifacts"
mkdir -p "$ARTIFACTS_DIR"

# Configuration
API_URL="http://localhost:3001"
HEALTH_ENDPOINT="$API_URL/api/health"
TIMEOUT=10
OUTPUT_FILE="$ARTIFACTS_DIR/healthcheck.json"

echo "================================"
echo "Health Check Script"
echo "================================"
echo "Project Root: $PROJECT_ROOT"
echo "API URL: $API_URL"
echo "Output: $OUTPUT_FILE"
echo ""

# Function to check if server is running
check_server_running() {
    if curl -s --max-time $TIMEOUT "$HEALTH_ENDPOINT" > /dev/null 2>&1; then
        return 0
    else
        return 1
    fi
}

# Function to get health status
get_health_status() {
    curl -s --max-time $TIMEOUT "$HEALTH_ENDPOINT"
}

# Function to write results to JSON
write_results() {
    local status="$1"
    local message="$2"
    local version="$3"
    local features="$4"
    local timestamp=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
    
    cat > "$OUTPUT_FILE" << HEREDOC
{
  "status": "$status",
  "message": "$message",
  "timestamp": "$timestamp",
  "version": "$version",
  "features": $features,
  "server_url": "$API_URL",
  "endpoint": "$HEALTH_ENDPOINT"
}
HEREDOC
}

# Check if server is running
echo "Checking server at $HEALTH_ENDPOINT..."
if ! check_server_running; then
    echo "❌ FAIL: Server is not running"
    echo "Start server with: npm start"
    write_results "error" "Server not running" "unknown" "[]"
    exit 1
fi

echo "✅ Server is running"

# Get health status
echo "Fetching health status..."
HEALTH_JSON=$(get_health_status)

# Parse JSON response
VERSION=$(echo "$HEALTH_JSON" | jq -r '.version // "unknown"' 2>/dev/null || echo "unknown")
STATUS=$(echo "$HEALTH_JSON" | jq -r '.status // "unknown"' 2>/dev/null || echo "unknown")
FEATURES=$(echo "$HEALTH_JSON" | jq -r '.features // []' 2>/dev/null || echo "[]")

echo "Version: $VERSION"
echo "Status: $STATUS"
echo "Features: $(echo $FEATURES | tr '\n' ' ')"

# Check if version is v9
if [[ "$VERSION" == "9.0.0" ]]; then
    echo "✅ Version check passed: $VERSION"
else
    echo "⚠️  Warning: Expected version 9.0.0, got $VERSION"
fi

# Verify required features
REQUIRED_FEATURES=("top-5-careers" "recruiter-contacts" "ai-outreach-messages" "leash-tracking")
MISSING_FEATURES=0

for feature in "${REQUIRED_FEATURES[@]}"; do
    if echo "$FEATURES" | jq -e ".[] | select(. == \"$feature\")" > /dev/null 2>&1; then
        echo "✅ Feature enabled: $feature"
    else
        echo "❌ Feature missing: $feature"
        MISSING_FEATURES=$((MISSING_FEATURES + 1))
    fi
done

# Write results
write_results "ok" "Health check passed" "$VERSION" "$FEATURES"

echo ""
echo "================================"
if [ $MISSING_FEATURES -eq 0 ]; then
    echo "✅ Health check PASSED"
    echo "✅ Results written to: $OUTPUT_FILE"
    echo "================================"
    exit 0
else
    echo "❌ Health check FAILED"
    echo "❌ Missing $MISSING_FEATURES features"
    echo "================================"
    exit 1
fi
