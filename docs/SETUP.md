# 📚 Complete GitHub Setup & Deployment Guide - Recruitment AI Agent

## Table of Contents
1. [Create GitHub Repository](#create-github-repository)
2. [Clone to Your Mac](#clone-to-your-mac)
3. [Add Files with GitOps Workflow](#add-files-with-gitops-workflow)
4. [Create & Merge Branches](#create--merge-branches)
5. [Purchase OpenAI GPT-4o mini](#purchase-openai-gpt-4o-mini)
6. [Setup Environment Variables](#setup-environment-variables)
7. [Test Your Application](#test-your-application)

---

## PART 1: Create GitHub Repository

### Step 1.1: Create Repository on GitHub.com

1. Go to **https://github.com/new**
2. Fill in the form:
   - **Repository name**: `recruitment-ai-agent`
   - **Description**: `AI-powered recruitment agent that analyzes resumes and finds matching job opportunities`
   - **Visibility**: Choose **Public** (easier for demos)
   - Check ✓ "Add a README file"
   - Check ✓ "Add .gitignore" → Select "Node"
   - **License**: MIT
3. Click **Create Repository**

### Step 1.2: Copy Repository URL

On the repository page:
- Click green **Code** button
- Copy the HTTPS URL (e.g., `https://github.com/YOUR_USERNAME/recruitment-ai-agent.git`)
- Save it for next step

---

## PART 2: Clone to Your Mac

### Step 2.1: Open Terminal

```bash
# Open Terminal (Cmd + Space, type "Terminal", press Enter)
```

### Step 2.2: Navigate to Projects Directory

```bash
# Navigate to a good location
cd ~/Documents

# Or create a projects folder
mkdir -p ~/Projects/recruitment-ai
cd ~/Projects/recruitment-ai
```

### Step 2.3: Clone the Repository

```bash
# Clone using the URL you copied
git clone https://github.com/YOUR_USERNAME/recruitment-ai-agent.git

# Navigate into the directory
cd recruitment-ai-agent

# Verify you're in the right place
pwd  # Should show: /Users/YOUR_NAME/Projects/recruitment-ai/recruitment-ai-agent

# List what's there
ls -la
# Should show: README.md, .gitignore, .git/
```

### Step 2.4: Verify Git is Configured

```bash
# Check your git configuration
git config --global user.name

# If empty, set it:
git config --global user.name "Your Name"
git config --global user.email "your.email@gmail.com"

# Verify it worked
git config --global --list | grep user
```

---

## PART 3: Add Files with GitOps Workflow

GitOps is a clean workflow where:
1. Create a feature branch
2. Add/modify files
3. Commit changes
4. Create Pull Request
5. Merge to main

### Step 3.1: Create Directory Structure

```bash
# Make sure you're in the repo directory
cd recruitment-ai-agent

# Create folders for organizing files
mkdir -p src/backend
mkdir -p src/frontend
mkdir -p public
mkdir -p config
mkdir -p uploads

# Verify structure
tree -L 2
# Output should show new directories
```

### Step 3.2: Create Feature Branch

```bash
# Create a new branch for adding the recruitment agent
git checkout -b feature/add-recruitment-ai-agent-backend

# Verify you're on the new branch (you should see a * next to feature/...)
git branch
```

### Step 3.3: Add Recruitment Agent Backend File

Create `src/backend/recruitment-ai-agent.js`:

```bash
cat > src/backend/recruitment-ai-agent.js << 'BACKEND_EOF'
/**
 * Recruitment AI Agent
 * Analyzes resumes and finds matching job opportunities
 * Uses OpenAI GPT-4o mini for intelligent analysis
 */

const express = require('express');
const multer = require('multer');
const fs = require('fs');
const path = require('path');
const { OpenAI } = require('openai');
require('dotenv').config();

// Initialize OpenAI
const openai = new OpenAI({
  apiKey: process.env.OPENAI_API_KEY
});

// Setup Express
const app = express();
app.use(express.json());
app.use(express.static('public'));

// Setup file upload
const upload = multer({ 
  dest: 'uploads/',
  limits: { fileSize: 5 * 1024 * 1024 }
});

// Routes
app.get('/api/health', (req, res) => {
  res.json({ 
    status: 'ok', 
    message: 'Recruitment AI Agent API is running',
    version: '1.0.0'
  });
});

app.post('/api/upload-resume', upload.single('resume'), async (req, res) => {
  try {
    if (!req.file) {
      return res.status(400).json({ error: 'No resume file uploaded' });
    }

    console.log(`Processing resume: ${req.file.originalname}`);

    // Mock response for testing
    const mockProfile = {
      name: 'Test User',
      currentRole: 'Infrastructure Engineer',
      yearsExperience: 20,
      skills: ['Kubernetes', 'AWS', 'Python', 'DevOps'],
      targetRoles: ['VP of Infrastructure', 'Director of Engineering'],
      experience: 'Ready for OpenAI integration'
    };

    const mockMatches = [
      {
        id: 'job_001',
        title: 'VP of Infrastructure',
        company: 'Databricks',
        location: 'San Francisco, CA',
        matchScore: 92
      },
      {
        id: 'job_002',
        title: 'Director of Infrastructure',
        company: 'Scale AI',
        location: 'Remote',
        matchScore: 88
      }
    ];

    // Clean up file
    fs.unlinkSync(req.file.path);

    return res.json({
      success: true,
      userProfile: mockProfile,
      topMatches: mockMatches,
      totalMatches: 5,
      message: 'Resume processed successfully! OpenAI integration coming next.'
    });

  } catch (error) {
    if (req.file && fs.existsSync(req.file.path)) {
      fs.unlinkSync(req.file.path);
    }
    return res.status(500).json({ error: error.message });
  }
});

const PORT = process.env.PORT || 3001;
app.listen(PORT, () => {
  console.log(`\n╔════════════════════════════════════════════════════╗`);
  console.log(`║     RECRUITMENT AI AGENT - Server Running         ║`);
  console.log(`╚════════════════════════════════════════════════════╝\n`);
  console.log(`✅ Server running on http://localhost:${PORT}`);
  console.log(`📄 Upload resume at: http://localhost:${PORT}/\n`);
});

module.exports = app;
BACKEND_EOF
```

### Step 3.4: Add Frontend HTML File

Create `public/index.html`:

```bash
cat > public/index.html << 'FRONTEND_EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recruitment AI Agent</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            max-width: 900px;
            width: 100%;
            padding: 40px;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
        }

        .header h1 {
            font-size: 32px;
            color: #333;
            margin-bottom: 10px;
        }

        .header p {
            font-size: 16px;
            color: #666;
        }

        .badge {
            display: inline-block;
            background: #667eea;
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            margin-top: 10px;
        }

        .upload-area {
            border: 2px dashed #667eea;
            border-radius: 8px;
            padding: 40px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            margin-bottom: 30px;
        }

        .upload-area:hover {
            border-color: #764ba2;
            background: #f8f9ff;
        }

        .upload-area.dragging {
            border-color: #764ba2;
            background: #f0f2ff;
            transform: scale(1.02);
        }

        .upload-icon {
            font-size: 48px;
            margin-bottom: 15px;
        }

        .upload-text {
            color: #333;
            font-size: 16px;
            font-weight: 500;
            margin-bottom: 5px;
        }

        .upload-subtext {
            color: #999;
            font-size: 14px;
        }

        input[type="file"] {
            display: none;
        }

        .button {
            background: #667eea;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 600;
        }

        .button:hover {
            background: #764ba2;
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.4);
        }

        .loading {
            display: none;
            text-align: center;
            padding: 30px;
        }

        .spinner {
            border: 4px solid #f3f3f3;
            border-top: 4px solid #667eea;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            animation: spin 1s linear infinite;
            margin: 0 auto 15px;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .results {
            display: none;
            margin-top: 40px;
        }

        .profile-card {
            background: #f8f9ff;
            border-left: 4px solid #667eea;
            padding: 20px;
            border-radius: 6px;
            margin-bottom: 30px;
        }

        .profile-card h2 {
            color: #333;
            margin-bottom: 15px;
        }

        .profile-item {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            color: #666;
            font-size: 14px;
        }

        .jobs-section {
            margin-top: 30px;
        }

        .job-card {
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 15px;
            transition: all 0.3s;
        }

        .job-card:hover {
            border-color: #667eea;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.2);
        }

        .job-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }

        .job-company {
            font-size: 14px;
            color: #666;
            margin-top: 2px;
        }

        .match-score {
            background: #667eea;
            color: white;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            display: inline-block;
            margin-top: 10px;
        }

        .error {
            background: #fee;
            border: 1px solid #fcc;
            border-radius: 6px;
            padding: 15px;
            color: #c33;
            margin-bottom: 20px;
            display: none;
        }

        .success {
            background: #efe;
            border: 1px solid #cfc;
            border-radius: 6px;
            padding: 15px;
            color: #3c3;
            margin-bottom: 20px;
            display: none;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🤖 Recruitment AI Agent</h1>
            <p>Upload your resume and let AI find your perfect job match</p>
            <div class="badge">Powered by OpenAI</div>
        </div>

        <div class="error" id="error"></div>
        <div class="success" id="success"></div>

        <div id="uploadSection">
            <div class="upload-area" id="uploadArea">
                <div class="upload-icon">📄</div>
                <div class="upload-text">Upload your resume</div>
                <div class="upload-subtext">PDF or TXT format, max 5MB</div>
                <input type="file" id="fileInput" accept=".pdf,.txt" />
            </div>

            <div style="text-align: center;">
                <button class="button" id="uploadButton">Choose File</button>
                <p style="color: #999; font-size: 14px; margin-top: 10px;">or drag and drop your resume above</p>
            </div>
        </div>

        <div class="loading" id="loading">
            <div class="spinner"></div>
            <p style="color: #666; font-weight: 500;">Analyzing your resume...</p>
            <p style="color: #999; font-size: 14px; margin-top: 5px;">AI is extracting your profile and finding matches</p>
        </div>

        <div class="results" id="results">
            <div id="resultContent"></div>
        </div>
    </div>

    <script>
        const fileInput = document.getElementById('fileInput');
        const uploadButton = document.getElementById('uploadButton');
        const uploadArea = document.getElementById('uploadArea');
        const uploadSection = document.getElementById('uploadSection');
        const loading = document.getElementById('loading');
        const results = document.getElementById('results');
        const errorDiv = document.getElementById('error');
        const successDiv = document.getElementById('success');

        uploadButton.addEventListener('click', () => fileInput.click());

        fileInput.addEventListener('change', (e) => {
            if (e.target.files[0]) handleResume(e.target.files[0]);
        });

        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.classList.add('dragging');
        });

        uploadArea.addEventListener('dragleave', () => {
            uploadArea.classList.remove('dragging');
        });

        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.classList.remove('dragging');
            if (e.dataTransfer.files[0]) handleResume(e.dataTransfer.files[0]);
        });

        async function handleResume(file) {
            try {
                if (!['application/pdf', 'text/plain'].includes(file.type)) {
                    showError('Please upload a PDF or TXT file');
                    return;
                }

                if (file.size > 5 * 1024 * 1024) {
                    showError('File must be less than 5MB');
                    return;
                }

                uploadSection.style.display = 'none';
                loading.style.display = 'block';
                results.style.display = 'none';

                const formData = new FormData();
                formData.append('resume', file);

                const response = await fetch('/api/upload-resume', {
                    method: 'POST',
                    body: formData
                });

                if (!response.ok) {
                    const error = await response.json();
                    throw new Error(error.error || 'Upload failed');
                }

                const data = await response.json();

                loading.style.display = 'none';
                
                let html = `
                    <div class="profile-card">
                        <h2>Your Profile</h2>
                        <div class="profile-item">
                            <strong>Name:</strong>
                            <span>${data.userProfile.name}</span>
                        </div>
                        <div class="profile-item">
                            <strong>Current Role:</strong>
                            <span>${data.userProfile.currentRole}</span>
                        </div>
                        <div class="profile-item">
                            <strong>Experience:</strong>
                            <span>${data.userProfile.yearsExperience} years</span>
                        </div>
                        <div class="profile-item">
                            <strong>Skills:</strong>
                            <span>${data.userProfile.skills.join(', ')}</span>
                        </div>
                    </div>
                    
                    <div class="jobs-section">
                        <h2>Top Matching Opportunities</h2>
                `;

                data.topMatches.forEach(job => {
                    html += `
                        <div class="job-card">
                            <div class="job-title">${job.title}</div>
                            <div class="job-company">${job.company}</div>
                            <div class="match-score">⭐ ${job.matchScore}% Match</div>
                            <div style="margin-top: 10px; font-size: 14px; color: #666;">
                                📍 ${job.location}
                            </div>
                        </div>
                    `;
                });

                html += '</div>';
                document.getElementById('resultContent').innerHTML = html;
                results.style.display = 'block';
                showSuccess(`✅ Found ${data.totalMatches} matching jobs!`);

            } catch (error) {
                loading.style.display = 'none';
                uploadSection.style.display = 'block';
                showError(`Error: ${error.message}`);
            }
        }

        function showError(message) {
            errorDiv.textContent = message;
            errorDiv.style.display = 'block';
            setTimeout(() => errorDiv.style.display = 'none', 5000);
        }

        function showSuccess(message) {
            successDiv.textContent = message;
            successDiv.style.display = 'block';
            setTimeout(() => successDiv.style.display = 'none', 5000);
        }
    </script>
</body>
</html>
FRONTEND_EOF
```

### Step 3.5: Create package.json

```bash
cat > package.json << 'PKG_EOF'
{
  "name": "recruitment-ai-agent",
  "version": "1.0.0",
  "description": "AI-powered recruitment agent that analyzes resumes and finds matching job opportunities",
  "main": "src/backend/recruitment-ai-agent.js",
  "scripts": {
    "start": "node src/backend/recruitment-ai-agent.js",
    "dev": "nodemon src/backend/recruitment-ai-agent.js"
  },
  "keywords": ["ai", "recruitment", "resume", "job-matching", "openai", "gpt-4o-mini"],
  "author": "Your Name",
  "license": "MIT",
  "dependencies": {
    "express": "^4.18.2",
    "multer": "^1.4.5-lts.1",
    "pdfparse": "^1.1.1",
    "openai": "^4.0.0",
    "dotenv": "^16.3.1"
  },
  "devDependencies": {
    "nodemon": "^3.0.1"
  },
  "engines": {
    "node": ">=16.0.0",
    "npm": ">=8.0.0"
  }
}
PKG_EOF
```

### Step 3.6: Create .env.example

```bash
cat > .env.example << 'ENV_EOF'
# OpenAI Configuration
OPENAI_API_KEY=sk-your-api-key-here

# Server Configuration
PORT=3001
NODE_ENV=development

# Note: Copy this file to .env and fill in your actual values
# NEVER commit .env to GitHub - it's in .gitignore
ENV_EOF
```

### Step 3.7: Update .gitignore

```bash
cat >> .gitignore << 'GIT_EOF'
.env
.env.local
uploads/
*.log
GIT_EOF
```

### Step 3.8: Check Status Before Committing

```bash
# See what files have changed
git status

# Expected output should show:
# - package.json (new)
# - src/backend/recruitment-ai-agent.js (new)
# - public/index.html (new)
# - .env.example (new)
# - .gitignore (modified)

# Do NOT see .env or uploads/ - that means .gitignore is working!
```

---

## PART 4: Create & Merge Branches (GitOps Workflow)

### Step 4.1: Commit Changes to Feature Branch

```bash
# Add all new files
git add .

# Commit with descriptive message
git commit -m "feat: Add recruitment AI agent backend and frontend

- Add Express server for handling resume uploads
- Add beautiful HTML/CSS frontend with drag-drop support
- Add OpenAI integration structure (ready for API key)
- Add package.json with all dependencies
- Add .env.example for configuration
- Complete project scaffolding"

# Verify commit
git log --oneline -n 2
```

### Step 4.2: Push Feature Branch to GitHub

```bash
# Push the feature branch
git push origin feature/add-recruitment-ai-agent-backend

# Verify on GitHub:
# Go to https://github.com/YOUR_USERNAME/recruitment-ai-agent
# You should see a "Compare & pull request" button
```

### Step 4.3: Create Pull Request on GitHub

1. Go to your GitHub repository
2. Click the **Compare & pull request** button (green, at top)
3. Fill in the form:
   - **Title**: `feat: Add recruitment AI agent backend and frontend`
   - **Description**:
   ```
   ## Changes
   - ✅ Add Express server for resume uploads
   - ✅ Add beautiful HTML/CSS frontend with drag-drop
   - ✅ Add OpenAI integration structure
   - ✅ Add package.json with dependencies
   - ✅ Add environment configuration
   
   ## Testing
   - ✅ Tested locally
   - ✅ No console errors
   - ✅ UI loads correctly
   
   ## Ready for
   - [ ] OpenAI API integration
   - [ ] Testing with real resumes
   - [ ] Full deployment
   ```
4. Click **Create pull request**

### Step 4.4: Review & Merge Pull Request

On GitHub:
1. You'll see the PR with all changes
2. Click **Merge pull request**
3. Select **Create a merge commit**
4. Click **Confirm merge**
5. Click **Delete branch** (keeps repo clean)

### Step 4.5: Pull Changes Back to Your Mac

```bash
# Switch back to main branch
git checkout main

# Pull the merged changes
git pull origin main

# Verify latest code
git log --oneline -n 3

# Optional: Delete local feature branch
git branch -d feature/add-recruitment-ai-agent-backend
```

---

## PART 5: Purchase OpenAI GPT-4o mini

### Step 5.1: Create OpenAI Account

1. Go to **https://platform.openai.com**
2. Click **Sign up**
3. Use email or Google/GitHub
4. Follow sign-up flow
5. Verify email

### Step 5.2: Add Payment Method

1. After login, go to **Account** → **Billing overview**
2. Click **Set up paid account**
3. Select **Pay as you go**
4. Add credit card
5. Verify billing address

### Step 5.3: Set Spending Limits (IMPORTANT!)

1. Go to **Billing** → **Usage limits**
2. Set **Hard limit**: $10/month
3. Set **Soft limit**: $5/month
4. Click **Save**

**This prevents accidental overspending!**

### Step 5.4: Create API Key

1. Go to **API keys** at https://platform.openai.com/api-keys
2. Click **Create new secret key**
3. Name it: `recruitment-ai-agent-dev`
4. Click **Create**
5. **COPY THE KEY IMMEDIATELY** (won't see it again!)
6. Store safely (1Password, etc.)

---

## PART 6: Setup Environment Variables

### Step 6.1: Create .env File

```bash
# Navigate to your project
cd ~/Projects/recruitment-ai/recruitment-ai-agent

# Create .env file
cat > .env << 'ENV_SETUP_EOF'
# OpenAI Configuration
OPENAI_API_KEY=sk-paste-your-key-here

# Server Configuration
PORT=3001
NODE_ENV=development
ENV_SETUP_EOF
```

### Step 6.2: Add Your Actual API Key

```bash
# Open .env in editor
nano .env

# Replace "sk-paste-your-key-here" with your actual key
# Save (Ctrl+O, Enter, Ctrl+X)
```

### Step 6.3: Verify Protection

```bash
# Check .env is in .gitignore
cat .gitignore | grep .env

# Verify .env NOT in git staging
git status

# Should NOT show .env
```

---

## PART 7: Test Your Application

### Step 7.1: Install Dependencies

```bash
cd ~/Projects/recruitment-ai/recruitment-ai-agent

# Install
npm install

# Should complete without errors
```

### Step 7.2: Start the Server

```bash
# Start application
npm start

# Expected output:
# ╔════════════════════════════════════════════════════╗
# ║     RECRUITMENT AI AGENT - Server Running         ║
# ╚════════════════════════════════════════════════════╝
#
# ✅ Server running on http://localhost:3001
# 📄 Upload resume at: http://localhost:3001/
```

### Step 7.3: Test in Browser

1. Open browser
2. Go to **http://localhost:3001**
3. You should see the Recruitment AI Agent interface
4. Try uploading a test resume
5. Verify it processes

### Step 7.4: Check Server Logs

In Terminal (where server is running), you should see:
```
Processing resume: test.pdf
```

### Step 7.5: Test API

Open new Terminal tab:

```bash
# Test health endpoint
curl http://localhost:3001/api/health

# Should return:
# {"status":"ok","message":"Recruitment AI Agent API is running","version":"1.0.0"}
```

### Step 7.6: Stop the Server

```bash
# Press Ctrl+C to stop
Ctrl+C
```

---

## ✅ What You've Accomplished

✅ Created GitHub repository named `recruitment-ai-agent`
✅ Cloned to your Mac
✅ Created proper folder structure
✅ Created feature branch
✅ Added 5 key files
✅ Committed with GitOps workflow
✅ Created & merged Pull Request
✅ Purchased OpenAI account
✅ Created & configured API key
✅ Setup .env file securely
✅ Tested locally ✅

---

## 🎯 Next Steps

1. Integrate OpenAI API into backend
2. Build resume analysis with GPT-4o mini
3. Implement job matching algorithm
4. Add user database (optional)
5. Deploy to production

---

## 📚 GitOps Workflow Reference

For any future feature:

```bash
# 1. Create feature branch
git checkout -b feature/your-feature-name

# 2. Make changes
# ... edit files ...

# 3. Commit
git add .
git commit -m "feat: Description"

# 4. Push
git push origin feature/your-feature-name

# 5. Create PR on GitHub

# 6. Merge PR on GitHub

# 7. Sync local
git checkout main
git pull origin main
```

---

**You're all set! Your recruitment-ai-agent is ready for development! 🚀**
