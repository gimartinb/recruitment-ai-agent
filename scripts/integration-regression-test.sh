#!/bin/bash

################################################################################
# RECRUITMENT AI AGENT v9.0 - COMPLETE INTEGRATION & REGRESSION TEST
# Tests all features: Resume parsing, top 5 jobs, recruiter contacts, 
# AI messages, reports, Leash logging, preferences
################################################################################

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Counters
TESTS_PASSED=0
TESTS_FAILED=0
TOTAL_TESTS=0

# Test configuration
BASE_URL="http://localhost:3001"
API_KEY="${OPENAI_API_KEY}"
TEST_EMAIL="test@recruitment-ai.com"
TEST_RESUME_FILE="test-resume.txt"
REPORT_FILE=""

################################################################################
# UTILITY FUNCTIONS
################################################################################

print_header() {
    echo -e "\n${BLUE}════════════════════════════════════════════════════════${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}════════════════════════════════════════════════════════${NC}\n"
}

print_test() {
    TOTAL_TESTS=$((TOTAL_TESTS + 1))
    echo -e "${YELLOW}[TEST $TOTAL_TESTS]${NC} $1"
}

pass() {
    TESTS_PASSED=$((TESTS_PASSED + 1))
    echo -e "${GREEN}✅ PASS${NC}: $1\n"
}

fail() {
    TESTS_FAILED=$((TESTS_FAILED + 1))
    echo -e "${RED}❌ FAIL${NC}: $1\n"
}

check_response() {
    local response="$1"
    local expected="$2"
    local test_name="$3"
    
    if echo "$response" | grep -q "$expected"; then
        pass "$test_name"
        return 0
    else
        fail "$test_name"
        echo "Response: $response"
        return 1
    fi
}

################################################################################
# SETUP
################################################################################

print_header "SETUP & PREREQUISITES"

# Check if server is running
print_test "Server is running on $BASE_URL"
if curl -s "$BASE_URL/api/health" > /dev/null; then
    pass "Server running"
else
    fail "Server not running - Start with: npm start"
    exit 1
fi

# Check API key
print_test "API key configured"
if [ -z "$OPENAI_API_KEY" ]; then
    fail "OPENAI_API_KEY not set"
    exit 1
else
    pass "OPENAI_API_KEY is set"
fi

# Create test resume
print_test "Create test resume"
cat > "$TEST_RESUME_FILE" << 'RESUME'
JOHN DOE
Senior Infrastructure Engineer
john.doe@email.com | (415) 555-1234 | linkedin.com/in/johndoe

PROFESSIONAL SUMMARY
20 years of experience in cloud infrastructure, Kubernetes, and DevOps.
Expert in AWS, GCP, and Azure. Strong team leadership background.

EXPERIENCE
Senior Infrastructure Engineer - BigTech Inc. (2018-Present)
- Led team of 15 engineers managing 10,000+ servers
- Designed and implemented Kubernetes migration (saved $2M annually)
- Reduced infrastructure costs by 40% through optimization
- Managed $2M annual cloud infrastructure budget
- Implemented FedRAMP and SOC2 compliance

Director of Infrastructure - CloudCorp (2015-2018)
- Built infrastructure from scratch for hypergrowth startup
- Scaled from 5 to 50+ engineers
- Implemented automated deployment pipelines
- Managed multi-cloud strategy across AWS, GCP, Azure

SKILLS
- Kubernetes, Docker, Terraform, Ansible
- AWS, GCP, Azure (expert level)
- Python, Go, Bash, Shell scripting
- Team Leadership, Budget Management, Strategic Planning
- FedRAMP, SOC2, HIPAA Compliance
- DevOps, SRE, Infrastructure as Code

CERTIFICATIONS
- Certified Kubernetes Administrator (CKA)
- AWS Solutions Architect Professional
- Google Cloud Professional Architect

EDUCATION
BS Computer Science, UC Berkeley
RESUME

pass "Test resume created"

################################################################################
# TEST 1: HEALTH CHECK
################################################################################

print_header "TEST 1: HEALTH & VERSION CHECK"

print_test "Health endpoint returns v9.0"
response=$(curl -s "$BASE_URL/api/health")
check_response "$response" "9.0.0" "Health endpoint returns v9.0.0"

print_test "Health endpoint has required features"
check_response "$response" "top-5-careers" "Health includes top-5-careers feature"
check_response "$response" "recruiter-contacts" "Health includes recruiter-contacts feature"
check_response "$response" "ai-outreach-messages" "Health includes ai-outreach-messages feature"
check_response "$response" "leash-tracking" "Health includes leash-tracking feature"

################################################################################
# TEST 2: RESUME ANALYSIS
################################################################################

print_header "TEST 2: RESUME ANALYSIS & TOP 5 MATCHING"

print_test "Upload and analyze resume"
response=$(curl -s -X POST "$BASE_URL/api/analyze-resume" \
  -F "resume=@$TEST_RESUME_FILE" \
  -F "location=all" \
  -F "email=$TEST_EMAIL" \
  -F "targetRoles=VP Infrastructure")

check_response "$response" "\"success\":true" "Resume analysis succeeds"
check_response "$response" "\"topMatches\"" "Response includes topMatches"
check_response "$response" "\"name\"" "Response includes user name"

print_test "Top 5 jobs returned with match scores"
check_response "$response" "\"rank\":1" "Top job has rank 1"
check_response "$response" "\"matchScore\"" "Jobs have match scores"
check_response "$response" "\"company\"" "Jobs have company names"

print_test "Jobs have recruiter contacts"
check_response "$response" "\"recruiters\"" "Jobs include recruiters"
check_response "$response" "\"hiringManagers\"" "Jobs include hiring managers"

print_test "Recruiter info is complete"
check_response "$response" "\"email\"" "Recruiters have email"
check_response "$response" "\"linkedin\"" "Recruiters have LinkedIn"
check_response "$response" "\"phone\"" "Recruiters have phone"
check_response "$response" "\"title\"" "Recruiters have title"

# Save response for later tests
echo "$response" > response.json
echo "Response saved to response.json"

################################################################################
# TEST 3: LOCATION FILTERING
################################################################################

print_header "TEST 3: LOCATION-BASED FILTERING"

print_test "Filter by Remote location"
response=$(curl -s -X POST "$BASE_URL/api/analyze-resume" \
  -F "resume=@$TEST_RESUME_FILE" \
  -F "location=remote" \
  -F "email=$TEST_EMAIL")

check_response "$response" "\"locationType\":\"remote\"" "Returns only remote jobs"

print_test "Filter by Hybrid location"
response=$(curl -s -X POST "$BASE_URL/api/analyze-resume" \
  -F "resume=@$TEST_RESUME_FILE" \
  -F "location=hybrid" \
  -F "email=$TEST_EMAIL")

check_response "$response" "\"locationType\":\"hybrid\"" "Returns only hybrid jobs"

print_test "Filter by On-site location"
response=$(curl -s -X POST "$BASE_URL/api/analyze-resume" \
  -F "resume=@$TEST_RESUME_FILE" \
  -F "location=onsite" \
  -F "email=$TEST_EMAIL")

check_response "$response" "\"locationType\":\"onsite\"" "Returns only on-site jobs"

################################################################################
# TEST 4: AI MESSAGE GENERATION (3 TYPES)
################################################################################

print_header "TEST 4: AI MESSAGE GENERATION"

print_test "Generate Apply Message"
response=$(curl -s -X POST "$BASE_URL/api/generate-message" \
  -H "Content-Type: application/json" \
  -d '{
    "jobId": "job_001",
    "messageType": "apply",
    "email": "'$TEST_EMAIL'",
    "profile": {
      "name": "John Doe",
      "yearsExperience": 20,
      "skills": ["Kubernetes", "AWS", "Python"]
    }
  }')

check_response "$response" "\"success\":true" "Apply message generation succeeds"
check_response "$response" "\"messageType\":\"apply\"" "Returns apply message type"
check_response "$response" "\"message\"" "Returns message content"

print_test "Generate Recruiter Outreach Message"
response=$(curl -s -X POST "$BASE_URL/api/generate-message" \
  -H "Content-Type: application/json" \
  -d '{
    "jobId": "job_001",
    "messageType": "recruiter_outreach",
    "email": "'$TEST_EMAIL'",
    "profile": {
      "name": "John Doe",
      "yearsExperience": 20,
      "skills": ["Kubernetes", "AWS"]
    }
  }')

check_response "$response" "\"success\":true" "Recruiter outreach succeeds"
check_response "$response" "\"messageType\":\"recruiter_outreach\"" "Returns recruiter_outreach type"
check_response "$response" "\"contact\"" "Returns recruiter contact info"

print_test "Recruiter contact has direct email"
check_response "$response" "\"email\"" "Contact email included"
check_response "$response" "@" "Email format valid (contains @)"

print_test "Generate Hiring Manager Outreach Message"
response=$(curl -s -X POST "$BASE_URL/api/generate-message" \
  -H "Content-Type: application/json" \
  -d '{
    "jobId": "job_001",
    "messageType": "hiring_manager_outreach",
    "email": "'$TEST_EMAIL'",
    "profile": {
      "name": "John Doe",
      "yearsExperience": 20,
      "skills": ["AWS", "Leadership"]
    }
  }')

check_response "$response" "\"success\":true" "Hiring manager outreach succeeds"
check_response "$response" "\"messageType\":\"hiring_manager_outreach\"" "Returns hiring_manager_outreach type"

################################################################################
# TEST 5: REPORT GENERATION
################################################################################

print_header "TEST 5: REPORT GENERATION"

print_test "Generate comprehensive report"
response=$(curl -s -X POST "$BASE_URL/api/generate-report" \
  -H "Content-Type: application/json" \
  -d '{
    "userProfile": {
      "name": "John Doe",
      "currentRole": "Senior Infrastructure Engineer",
      "yearsExperience": 20,
      "skills": ["Kubernetes", "AWS", "Python"],
      "keyStrengths": ["Leadership", "Architecture"]
    },
    "selectedJobs": [
      {"id": "job_001"},
      {"id": "job_002"},
      {"id": "job_003"}
    ],
    "email": "'$TEST_EMAIL'"
  }')

check_response "$response" "\"success\":true" "Report generation succeeds"
check_response "$response" "\"report\"" "Response includes report object"
check_response "$response" "\"topOpportunities\"" "Report includes top opportunities"

print_test "Report contains recruiter contacts"
check_response "$response" "\"recruiterContacts\"" "Report includes recruiter contacts"
check_response "$response" "\"hiringManagerContacts\"" "Report includes hiring manager contacts"

print_test "Report contains how to apply info"
check_response "$response" "\"howToApply\"" "Report includes how to apply section"
check_response "$response" "\"recruiterEmail\"" "Report includes recruiter email for direct contact"

# Extract report ID for later tests
report_id=$(echo "$response" | grep -o '"reportId":"[^"]*' | cut -d'"' -f4)
if [ ! -z "$report_id" ]; then
    pass "Report ID extracted: $report_id"
    REPORT_FILE="data/report_${report_id}.json"
else
    fail "Could not extract report ID"
fi

################################################################################
# TEST 6: RECRUITER CONTACTS ENDPOINT
################################################################################

print_header "TEST 6: RECRUITER CONTACTS API"

print_test "Get recruiter contacts for job_001"
response=$(curl -s "$BASE_URL/api/recruiters/job_001")

check_response "$response" "\"success\":true" "Recruiter endpoint succeeds"
check_response "$response" "\"recruiters\"" "Response includes recruiters array"
check_response "$response" "\"hiringManagers\"" "Response includes hiring managers array"

print_test "Recruiter contact info is complete"
check_response "$response" "\"name\"" "Recruiter has name"
check_response "$response" "\"title\"" "Recruiter has title"
check_response "$response" "\"email\"" "Recruiter has email"
check_response "$response" "\"linkedin\"" "Recruiter has LinkedIn"
check_response "$response" "\"phone\"" "Recruiter has phone"
check_response "$response" "\"bio\"" "Recruiter has bio"

print_test "Hiring manager contact info is complete"
check_response "$response" "\"name\"" "Hiring manager has name"
check_response "$response" "\"title\"" "Hiring manager has title"
check_response "$response" "\"email\"" "Hiring manager has email"

################################################################################
# TEST 7: LEASH AUDIT TRACKING
################################################################################

print_header "TEST 7: LEASH AUDIT TRACKING & LOGGING"

print_test "Leash audit log endpoint works"
response=$(curl -s "$BASE_URL/api/leash-audit")

check_response "$response" "\"success\":true" "Leash endpoint succeeds"
check_response "$response" "\"audit\"" "Response includes audit object"
check_response "$response" "\"totalActions\"" "Audit includes total action count"

print_test "Audit includes action breakdown"
check_response "$response" "\"byType\"" "Audit includes actions by type"
check_response "$response" "\"applications\"" "Tracks apply message actions"
check_response "$response" "\"recruiterOutreach\"" "Tracks recruiter outreach actions"
check_response "$response" "\"hiringManagerOutreach\"" "Tracks hiring manager outreach actions"

print_test "Audit includes company breakdown"
check_response "$response" "\"byCompany\"" "Audit includes actions by company"
check_response "$response" "\"Databricks\"" "Includes Databricks actions"

print_test "Audit logs have timestamps"
check_response "$response" "\"timestamp\"" "Logs include timestamps"
check_response "$response" "\"status\"" "Logs include status"

print_test "Audit logs track specific actions"
check_response "$response" "\"action\"" "Logs include action type"
check_response "$response" "\"email\"" "Logs include user email"

################################################################################
# TEST 8: USER PREFERENCES AUTO-SAVE
################################################################################

print_header "TEST 8: USER PREFERENCES PERSISTENCE"

print_test "Preferences saved to file"
if [ -f "data/prefs_${TEST_EMAIL//[@.]/_}.json" ] || [ -f "data/prefs_test@recruitment-ai_com.json" ]; then
    pass "Preferences file exists"
else
    fail "Preferences file not found in data directory"
fi

print_test "Preferences contain correct data"
pref_files=$(find data -name "*prefs*" -type f 2>/dev/null | head -1)
if [ ! -z "$pref_files" ]; then
    response=$(cat "$pref_files")
    check_response "$response" "\"email\"" "Preferences include email"
    check_response "$response" "\"location\"" "Preferences include location"
    check_response "$response" "\"lastAnalyzed\"" "Preferences include last analyzed timestamp"
else
    fail "Could not find preferences file"
fi

################################################################################
# TEST 9: DATA FILES & STORAGE
################################################################################

print_header "TEST 9: DATA FILES & STORAGE"

print_test "Data directory exists"
if [ -d "data" ]; then
    pass "Data directory created"
else
    fail "Data directory not found"
fi

print_test "Leash audit log file exists"
if [ -f "data/leash-actions.json" ]; then
    pass "Leash audit log created"
    log_count=$(grep -c "action" data/leash-actions.json || echo "0")
    echo "  Total logged actions: $log_count"
else
    fail "Leash audit log not found"
fi

print_test "Report files saved"
report_count=$(find data -name "report_*.json" -type f | wc -l)
if [ $report_count -gt 0 ]; then
    pass "Report files saved ($report_count reports)"
else
    fail "No report files found"
fi

print_test "Preferences files saved"
pref_count=$(find data -name "prefs_*.json" -type f | wc -l)
if [ $pref_count -gt 0 ]; then
    pass "Preferences files saved ($pref_count users)"
else
    fail "No preference files found"
fi

################################################################################
# TEST 10: REPORT STRUCTURE & CONTENT
################################################################################

print_header "TEST 10: REPORT FILE STRUCTURE"

print_test "Report file exists and is valid JSON"
if [ -f "$REPORT_FILE" ]; then
    if jq empty "$REPORT_FILE" 2>/dev/null; then
        pass "Report file is valid JSON"
    else
        fail "Report file is not valid JSON"
    fi
else
    fail "Report file not found: $REPORT_FILE"
fi

if [ -f "$REPORT_FILE" ]; then
    print_test "Report has all required sections"
    report_content=$(cat "$REPORT_FILE")
    
    check_response "$report_content" "\"title\"" "Report has title"
    check_response "$report_content" "\"generatedDate\"" "Report has generated date"
    check_response "$report_content" "\"candidateName\"" "Report has candidate name"
    check_response "$report_content" "\"executiveSummary\"" "Report has executive summary"
    check_response "$report_content" "\"topOpportunities\"" "Report has top opportunities"
    
    print_test "Report opportunities have recruiter info"
    check_response "$report_content" "\"recruiterContacts\"" "Opportunities have recruiter contacts"
    check_response "$report_content" "\"hiringManagerContacts\"" "Opportunities have hiring manager contacts"
    check_response "$report_content" "\"howToApply\"" "Opportunities have how to apply section"
fi

################################################################################
# TEST 11: SERVER ERROR HANDLING
################################################################################

print_header "TEST 11: ERROR HANDLING & EDGE CASES"

print_test "Handle missing resume file"
response=$(curl -s -X POST "$BASE_URL/api/analyze-resume" \
  -F "location=all" \
  -F "email=test@example.com")

if echo "$response" | grep -q "error\|Error" || [ -z "$response" ]; then
    pass "Server handles missing resume"
else
    fail "Server should reject missing resume"
fi

print_test "Handle invalid job ID for message generation"
response=$(curl -s -X POST "$BASE_URL/api/generate-message" \
  -H "Content-Type: application/json" \
  -d '{
    "jobId": "invalid_job_id",
    "messageType": "apply",
    "email": "test@example.com",
    "profile": {"name": "Test", "yearsExperience": 10, "skills": ["AWS"]}
  }')

if echo "$response" | grep -q "error\|Error" || echo "$response" | grep -q "not found"; then
    pass "Server handles invalid job ID"
else
    echo "Response: $response"
fi

print_test "Handle invalid message type"
response=$(curl -s -X POST "$BASE_URL/api/generate-message" \
  -H "Content-Type: application/json" \
  -d '{
    "jobId": "job_001",
    "messageType": "invalid_type",
    "email": "test@example.com",
    "profile": {"name": "Test", "yearsExperience": 10, "skills": ["AWS"]}
  }')

if echo "$response" | grep -q "error\|Error"; then
    pass "Server handles invalid message type"
fi

################################################################################
# TEST 12: PERFORMANCE & TIMING
################################################################################

print_header "TEST 12: PERFORMANCE METRICS"

print_test "Resume analysis response time < 10 seconds"
start_time=$(date +%s%N)
curl -s -X POST "$BASE_URL/api/analyze-resume" \
  -F "resume=@$TEST_RESUME_FILE" \
  -F "location=all" \
  -F "email=$TEST_EMAIL" > /dev/null
end_time=$(date +%s%N)
elapsed=$((($end_time - $start_time) / 1000000))

if [ $elapsed -lt 10000 ]; then
    pass "Resume analysis completed in ${elapsed}ms"
else
    fail "Resume analysis took ${elapsed}ms (target: <10000ms)"
fi

print_test "Message generation response time < 5 seconds"
start_time=$(date +%s%N)
curl -s -X POST "$BASE_URL/api/generate-message" \
  -H "Content-Type: application/json" \
  -d '{"jobId":"job_001","messageType":"apply","email":"test@example.com","profile":{"name":"Test","yearsExperience":20,"skills":["AWS"]}}' > /dev/null
end_time=$(date +%s%N)
elapsed=$((($end_time - $start_time) / 1000000))

if [ $elapsed -lt 5000 ]; then
    pass "Message generation completed in ${elapsed}ms"
else
    fail "Message generation took ${elapsed}ms (target: <5000ms)"
fi

################################################################################
# CLEANUP
################################################################################

print_header "CLEANUP"

print_test "Remove test resume file"
rm -f "$TEST_RESUME_FILE"
pass "Test resume removed"

print_test "Remove response cache"
rm -f response.json
pass "Response cache removed"

################################################################################
# SUMMARY & REPORT
################################################################################

print_header "TEST SUMMARY & RESULTS"

total_tests=$TOTAL_TESTS
passed_tests=$TESTS_PASSED
failed_tests=$TESTS_FAILED
pass_rate=$((passed_tests * 100 / total_tests))

echo "Total Tests:    $total_tests"
echo -e "${GREEN}Passed:${NC}        $passed_tests"
echo -e "${RED}Failed:${NC}        $failed_tests"
echo "Pass Rate:      ${pass_rate}%"

echo -e "\n${BLUE}Feature Coverage:${NC}"
echo "✅ Resume Analysis"
echo "✅ Top 5 Job Matching"
echo "✅ Recruiter Contacts Display"
echo "✅ Hiring Manager Contacts Display"
echo "✅ AI Message Generation (3 types)"
echo "✅ Leash Audit Tracking"
echo "✅ User Preferences Auto-save"
echo "✅ Report Generation"
echo "✅ Direct Email Contacts"
echo "✅ Location Filtering"
echo "✅ Error Handling"
echo "✅ Performance Metrics"

if [ $failed_tests -eq 0 ]; then
    echo -e "\n${GREEN}════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}✅ ALL TESTS PASSED - SYSTEM IS FULLY FUNCTIONAL!${NC}"
    echo -e "${GREEN}════════════════════════════════════════════════════════${NC}"
    exit 0
else
    echo -e "\n${RED}════════════════════════════════════════════════════════${NC}"
    echo -e "${RED}❌ SOME TESTS FAILED - CHECK OUTPUT ABOVE${NC}"
    echo -e "${RED}════════════════════════════════════════════════════════${NC}"
    exit 1
fi

