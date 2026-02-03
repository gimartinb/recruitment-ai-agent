#!/bin/bash
# Check for critical features
echo "=== Checking for LeashAuditLog class ==="
grep -c "class LeashAuditLog" src/backend/recruitment-ai-agent.js
# Expected: 1

echo "=== Checking for recruiter database ==="
grep -c "const recruiterDatabase" src/backend/recruitment-ai-agent.js
# Expected: 1

echo "=== Checking for mock jobs ==="
grep -c "id: 'job_" src/backend/recruitment-ai-agent.js
# Expected: 5

echo "=== Checking for API endpoints ==="
grep -c "app.post\|app.get" src/backend/recruitment-ai-agent.js
# Expected: 8+

# Check for critical features
echo "=== Checking for Select All button ==="
grep -c "Select All" public/index.html
# Expected: 1

echo "=== Checking for Report button ==="
grep -c "Generate Report" public/index.html
# Expected: 1+

echo "=== Checking for location dropdown ==="
grep -c "location" public/index.html
# Expected: Multiple matches

npm list express multer @anthropic-ai/sdk dotenv

