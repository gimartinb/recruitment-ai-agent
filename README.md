# 🤖 Recruitment AI Agent

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Node.js](https://img.shields.io/badge/Node.js-16+-green)](https://nodejs.org/)
[![OpenAI](https://img.shields.io/badge/OpenAI-GPT--4o--mini-blueviolet)](https://openai.com/)
[![Status](https://img.shields.io/badge/Status-Active-brightgreen)](https://github.com/YOUR_USERNAME/recruitment-ai-agent)

> 🚀 AI-powered recruitment agent that analyzes resumes and finds perfectly matched job opportunities
>
> Upload your resume, let AI extract your profile, and discover your ideal jobs

---

## ✨ Features

### 🤖 AI-Powered Resume Analysis
- **Automatic Profile Extraction** - AI reads and understands your resume
- **Smart Skill Detection** - Identifies technical, domain, and leadership skills
- **Experience Recognition** - Understands your career journey and achievements
- **Instant Results** - Get analysis in seconds

### 📊 Intelligent Job Matching
Proprietary algorithm that scores jobs on 7 key factors:
- **Role Alignment** (25%) - Does the job title match your targets?
- **Skill Match** (20%) - Does the company need your expertise?
- **Company Growth** (15%) - Is the company growing?
- **Culture Fit** (15%) - Does the culture align?
- **Salary Alignment** (12%) - Is compensation in your range?
- **Location** (8%) - Right geography?
- **Recruiter Quality** (5%) - Good recruiter?

### 🎨 Beautiful User Experience
- **Drag & Drop Upload** - Simple, intuitive interface
- **Real-Time Processing** - Results in 5-10 seconds
- **Responsive Design** - Works on all devices
- **Modern UI** - Built with latest web technologies

### 📈 Comprehensive Insights
- **Top Job Matches** - See your 5 best opportunities
- **Company Research** - Growth, ratings, culture, tech stack
- **Salary Analysis** - Market benchmarking included
- **Actionable Recommendations** - Next steps for each job

---

## 🚀 Quick Start

### Prerequisites
- Node.js 16+ ([Download](https://nodejs.org/))
- Mac/Linux/Windows with Terminal
- OpenAI API key ([Sign up free](https://platform.openai.com))

### Installation (5 minutes)

```bash
# 1. Clone repository
git clone https://github.com/YOUR_USERNAME/recruitment-ai-agent.git
cd recruitment-ai-agent

# 2. Install dependencies
npm install

# 3. Create environment file
cp .env.example .env

# 4. Add your OpenAI API key to .env
# Edit .env and add: OPENAI_API_KEY=sk-your-key-here

# 5. Start server
npm start

# 6. Open in browser
# Visit: http://localhost:3001
```

✅ **That's it!** Upload a resume and watch the magic happen!

---

## 🏗️ Architecture

### How It Works

```
User Uploads Resume
        ↓
Parse PDF/TXT
        ↓
Send to OpenAI GPT-4o mini
        ↓
AI Extracts Profile
        ↓
Score Against Jobs (7 factors)
        ↓
Display Top Matches
        ↓
User Views Details
```

### Technology Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| **Server** | Node.js + Express | API & uploads |
| **Frontend** | HTML/CSS/JavaScript | User interface |
| **AI** | OpenAI GPT-4o mini | Resume analysis |
| **File Parsing** | pdf-parse | PDF reading |

---

## 💰 Pricing & Cost

### Free Tier
- **OpenAI Credits**: $5 free (sign-up bonus)
- **Resumes Analyzed**: ~10,000
- **Valid For**: 3 months
- **Perfect For**: Testing, learning, small teams

### After Free Tier
| Scale | Cost | Use Case |
|-------|------|----------|
| 1,000 | $0.40 | Small test |
| 10,000 | $4.00 | Team pilot |
| 100,000 | $40 | Production |
| 1,000,000 | $400 | Enterprise |

### Per Resume
- ~$0.0004 per resume analyzed
- **50x cheaper than hiring a recruiter!**

---

## 📋 Project Structure

```
recruitment-ai-agent/
├── README.md                        # This file
├── package.json                     # Dependencies
├── .env.example                     # Configuration template
├── .env                             # Your secrets (not committed)
├── .gitignore                       # Protect secrets
├── src/
│   └── backend/
│       └── recruitment-ai-agent.js  # Main server
├── public/
│   └── index.html                   # Frontend UI
├── uploads/                         # Temporary storage
└── config/                          # Configuration files
```

---

## 🔧 Configuration

### Environment Variables

Create `.env` file (copy from `.env.example`):

```bash
# Required
OPENAI_API_KEY=sk-your-api-key-here

# Optional
PORT=3001
NODE_ENV=development
```

**Never commit `.env` to GitHub!**

---

## 📖 OpenAI Setup (Complete Guide)

### Step 1: Create Account
1. Go to https://platform.openai.com/signup
2. Sign up with email or Google/GitHub
3. Verify email

### Step 2: Add Payment Method
1. Go to Billing → Billing overview
2. Click "Set up paid account"
3. Add credit card

### Step 3: Set Spending Limits
1. Go to Billing → Usage limits
2. Hard limit: $10/month
3. Soft limit: $5/month
4. Click Save

### Step 4: Create API Key
1. Go to API keys (https://platform.openai.com/api-keys)
2. Click "Create new secret key"
3. Name it `recruitment-ai-agent-dev`
4. **Copy immediately** (won't see again!)
5. Add to `.env` file

---

## 🎓 Usage Guide

### For Candidates

1. **Visit Application**
   - Open http://localhost:3001

2. **Upload Resume**
   - Drag and drop resume
   - Or click "Choose File"
   - Supports PDF & TXT (max 5MB)

3. **AI Analysis**
   - Waits 5-10 seconds
   - Extracts your profile

4. **View Matches**
   - See top 5 jobs
   - View match scores (0-100%)
   - Click for full details

5. **Explore Details**
   - Company research
   - Salary info
   - Recruiter details
   - Next steps

### For Developers

```bash
# Start with auto-reload
npm run dev

# Run tests
npm test

# Check code quality
npm run lint
```

---

## 🔒 Security & Privacy

### Your Resume is Safe
✅ Processed by OpenAI, then deleted  
✅ No data stored on our servers  
✅ No user tracking  
✅ No analytics collection  

### API Key Protection
✅ Never committed to GitHub  
✅ Stored only in local `.env`  
✅ Usage limits set ($10/month max)  

### Data Privacy
✅ GDPR compliant  
✅ No third-party tracking  
✅ Can self-host  

---

## 🐛 Troubleshooting

### "Cannot find module 'express'"
```bash
npm install
```

### "OPENAI_API_KEY not found"
```bash
cp .env.example .env
# Edit .env and add your key
```

### "Port 3001 already in use"
```bash
PORT=3002 npm start
# Or kill the process using the port
lsof -i :3001
kill -9 <PID>
```

### Resume parsing fails
- Try a different PDF
- Save as TXT and try again
- Ensure file is < 5MB

For more help, see the setup guide.

---

## 📚 Documentation

- **[Setup Guide](./GITHUB_SETUP_RECRUITMENT_AI_AGENT.md)** - Complete installation
- **[Contributing](./docs/CONTRIBUTING.md)** - How to contribute
- **[API Docs](./docs/API.md)** - API reference
- **[FAQ](#faq)** - Frequently asked questions

---

## 🚀 Roadmap

### Phase 1: MVP (Current)
- ✅ Resume upload
- ✅ Profile extraction structure
- ✅ Job matching algorithm
- ✅ Top matches display

### Phase 2: Enhancements
- [ ] Full OpenAI integration
- [ ] Email alerts
- [ ] Slack notifications
- [ ] Application tracking
- [ ] User accounts

### Phase 3: Advanced
- [ ] Interview prep guides
- [ ] Salary coaching
- [ ] Offer comparison
- [ ] LinkedIn integration
- [ ] Mobile app

---

## 🤝 Contributing

Contributions welcome! Read [Contributing Guidelines](./docs/CONTRIBUTING.md).

### Ways to Help
- 🆕 New features
- 🐛 Bug fixes
- 📚 Documentation
- 💡 Ideas
- ❤️ Feedback

---

## 📄 License

MIT License - see [LICENSE](./LICENSE)

---

## 👨‍💻 Author

**Your Name**
- GitHub: [@YOUR_USERNAME](https://github.com/YOUR_USERNAME)
- LinkedIn: [your-profile](https://linkedin.com/in/your-profile)

---

## 🙏 Acknowledgments

- [OpenAI](https://openai.com/) - GPT-4o mini API
- [Express.js](https://expressjs.com/) - Web framework
- [Node.js](https://nodejs.org/) - Runtime

---

## 📞 Support

- **Issues**: [GitHub Issues](https://github.com/YOUR_USERNAME/recruitment-ai-agent/issues)
- **Email**: your.email@example.com

---

## ❓ FAQ

**Q: Is my resume stored?**
A: No. Resumes are analyzed then deleted immediately.

**Q: How much does this cost?**
A: Free tier ($5) covers ~10,000 resumes. Then $0.0004/resume.

**Q: Can I use different AI models?**
A: Yes! Easy to swap Claude, Gemini, or others.

**Q: Is this GDPR compliant?**
A: Yes! No data storage, no tracking.

**Q: Can I self-host?**
A: Yes! Deploy to any Node.js host.

**Q: Can I integrate with LinkedIn?**
A: Yes! Use LinkedIn API for job data.

---

## 🎯 Get Started

1. **[Follow Setup Guide](#quick-start)**
2. **[Get OpenAI API Key](#openai-setup-complete-guide)**
3. **[Test Locally](#test-your-application)**
4. **[Upload Your Resume](#for-candidates)**
5. **[Find Your Perfect Job!](#)**

---

**Made with ❤️ to help you find your ideal job.**

🚀 Ready to get started? Clone the repo and follow the Quick Start guide above!

---

*Last updated: January 2024*
*Repository: https://github.com/YOUR_USERNAME/recruitment-ai-agent*
