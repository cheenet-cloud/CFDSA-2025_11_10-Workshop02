# Workshop02 Setup Roadmap

## 🚀 Your Journey to a Working Application

```
┌─────────────────────────────────────────────────────────────────────────┐
│                    WORKSHOP02 SETUP ROADMAP                            │
│                    (Visual Step-by-Step Guide)                         │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## Phase 1: Prerequisites (5 minutes)

### What You Need
```
Your Computer
    ↓
    ├─ Windows 10 or 11  ✓ (already have)
    ├─ Admin access      ✓ (probably have)
    ├─ Internet          ✓ (downloading files)
    ├─ 2-3GB disk space  ✓ (for installations)
    └─ 2GB+ RAM          ✓ (for running)
```

### What You'll Install
```
Node.js v20.x LTS (with npm included)
    ↓
    └─ 200 MB download
    └─ 5 minute installation
    └─ Then restart PowerShell
```

---

## Phase 2: Quick Start (10 minutes)

### The 4-Step Setup
```
STEP 1: Download & Install Node.js
        ↓
        https://nodejs.org/
        ↓
        Run installer with defaults
        ↓
        Restart PowerShell
        ↓
        Verify: node --version

STEP 2: Navigate to Project
        ↓
        cd c:\Users\asus\OneDrive\Desktop\Container\Workshop02

STEP 3: Install Dependencies
        ↓
        npm install
        ↓
        ~500 MB downloaded
        ~3-5 minutes

STEP 4: Start Development
        ↓
        npm start
        ↓
        Automatically opens browser
        ↓
        http://localhost:4200
        ↓
        See "dov-bear" and random images ✓
```

---

## Phase 3: Verification (1 minute)

### 5 Quick Checks
```
✓ Check 1: Browser shows "dov-bear" title
           ↓
           http://localhost:4200

✓ Check 2: Images are displayed (4 random)
           ↓
           Refresh page → different images

✓ Check 3: Query parameters work
           ↓
           http://localhost:4200/#/?count=8
           ↓
           Now shows 8 images

✓ Check 4: Changes auto-reload
           ↓
           Edit src/styles.css
           ↓
           Save file
           ↓
           Browser updates automatically ✓

✓ Check 5: Stop server (Ctrl+C)
           ↓
           All working!
```

---

## Phase 4: Optional Enhancements

### Path A: Production Build (5 minutes)
```
npm run build
    ↓
    Optimizes for deployment
    ↓
    Creates dist/angular/browser/
    ↓
    Ready for web server
```

### Path B: Docker Container (15 minutes)
```
1. Install Docker
   https://www.docker.com/products/docker-desktop
   ↓
2. Build image
   docker build -t workshop02:v1 .
   ↓
3. Run container
   docker run -p 3000:3000 workshop02:v1
   ↓
4. Visit
   http://localhost:3000
```

### Path C: Kubernetes Deployment (20 minutes)
```
1. Install kubectl
   https://kubernetes.io/docs/tasks/tools/
   ↓
2. Connect to cluster
   kubectl config use-context your-cluster
   ↓
3. Deploy
   kubectl apply -f k8s/ --validate=false
   ↓
4. Monitor
   kubectl get pods -n cadangns
   ↓
5. Access via LoadBalancer IP
```

---

## Your Documentation Map

```
┌─ QUICKSTART.md (5 pages, 5 min read)
│  └─ "I want to run this NOW"
│     ↓
│     Read this first!
│
├─ SETUP.md (30+ pages, 30 min read)
│  └─ "I want detailed instructions"
│     ↓
│     Step-by-step for everything
│
├─ SYSTEM_REQUIREMENTS.md (15 pages)
│  └─ "Is my computer ready?"
│     ↓
│     Run verification script
│
├─ ANALYSIS.md (50+ pages, 60 min read)
│  └─ "How does this work?"
│     ↓
│     Complete architecture explained
│
├─ COMPONENTS.md (30+ pages, 30 min read)
│  └─ "What is the code doing?"
│     ↓
│     Every component explained
│
├─ DOCUMENTATION_INDEX.md (10 pages)
│  └─ "Where do I find things?"
│     ↓
│     Master navigation guide
│
└─ INSTALLATION_SUMMARY.md (This folder)
   └─ "What was done?"
      ↓
      Overview of all documentation
```

---

## Decision Tree: What's Your Situation?

```
START HERE
    │
    ├─ "I'm in a hurry" (5 min)
    │  └─ Read: QUICKSTART.md
    │     Then: Run npm install && npm start
    │
    ├─ "I want to understand" (60 min)
    │  └─ Read: QUICKSTART.md
    │     Then: COMPONENTS.md
    │     Then: ANALYSIS.md
    │
    ├─ "I need step-by-step" (30 min)
    │  └─ Read: SETUP.md
    │     Follow all steps exactly
    │
    ├─ "I want to deploy to Docker" (30 min)
    │  └─ Complete Quick Start
    │     Then: Follow SETUP.md Docker section
    │     Then: Run docker build & docker run
    │
    ├─ "I want Kubernetes" (45 min)
    │  └─ Complete Docker path
    │     Then: Install kubectl
    │     Then: kubectl apply -f k8s/
    │
    ├─ "I'm not sure if my system is ready" (15 min)
    │  └─ Read: SYSTEM_REQUIREMENTS.md
    │     Run: .\verify-setup.ps1
    │
    └─ "Something isn't working" (varies)
       └─ Check: SYSTEM_REQUIREMENTS.md
          Check: SETUP.md Troubleshooting
          Check: ANALYSIS.md
          Run: npm cache clean --force && npm install
```

---

## Command Quick Reference

### One-Liners That Work

```powershell
# Get everything running in 3 commands
npm install                        # Takes 3-5 minutes
npm start                          # Opens browser automatically
# Now edit files and see changes instantly!

# When you're done developing
npm run build                      # Creates optimized bundle
# Files in dist/angular/browser/ are production-ready

# For Docker lovers
docker build -t workshop02:v1 .    # Build image (~50-100 MB)
docker run -p 3000:3000 workshop02:v1  # Run it

# For Kubernetes fans
kubectl apply -f k8s/ --validate=false  # Deploy 3 replicas
kubectl get pods -n cadangns           # Check status
```

---

## What Gets Installed

```
After "npm install":

Workshop02/
├── node_modules/               (~500 MB)
│   ├── @angular/core/          ✓ Framework
│   ├── @angular/router/        ✓ Routing
│   ├── typescript/             ✓ Compiler
│   ├── karma/                  ✓ Test runner
│   └── ... (700+ packages)
│
├── .angular/                   ✓ CLI cache
│
└── src/                        ✓ Your source code
    ├── main.ts                 (bootstrap)
    ├── styles.css              (global styles)
    └── app/
        ├── app.ts              (root component)
        ├── app.config.ts       (routing config)
        └── components/main.ts  (main logic)
```

---

## What Works After Setup

### Immediately
```
✓ npm start                    → Dev server on localhost:4200
✓ Edit src/styles.css         → Changes appear instantly
✓ Edit src/app/              → Browser reloads automatically
✓ Browser refresh             → Get new random images
✓ Query params               → ?count=8 changes image count
```

### After npm run build
```
✓ dist/angular/browser/       → Production files ready
✓ index.html                  → HTML shell
✓ main-[HASH].js              → Application code
✓ polyfills-[HASH].js         → Framework overhead
✓ styles-[HASH].css           → All CSS bundled
✓ images/                     → All GIFs copied
```

### After docker build
```
✓ workshop02:v1               → Docker image ready
✓ docker run                  → Container runs on port 3000
✓ Caddy server               → Serves static files
✓ http://localhost:3000      → Production preview
```

### After kubectl apply
```
✓ 3 pods running             → Distributed across nodes
✓ Service created            → LoadBalancer on port 80
✓ Automatic rolling updates  → Zero downtime deployments
✓ kubectl get pods           → Monitor health
```

---

## Timeline: From Now Until Running

```
Timeline          Action              Duration    Cumulative
────────────────────────────────────────────────────────────
T+0               Start here          -           0 min
T+2               Download Node.js    2 min       2 min
T+7               Install Node.js     5 min       7 min
T+8               Restart PowerShell  1 min       8 min
T+9               Navigate folder     1 min       9 min
T+14              npm install         5 min       14 min
T+15              npm start           1 min       15 min
T+17              Browser loads       2 min       17 min
────────────────────────────────────────────────────────────
RESULT: Application running with "dov-bear" visible!

Optional continuations:
────────────────────────────────────────────────────────────
+5 min             npm run build                  22 min
+15 min            docker build                   37 min
+5 min             docker run                     42 min
+20 min            Install kubectl + deploy       62 min
────────────────────────────────────────────────────────────
FULL STACK: From zero to Kubernetes in 1 hour!
```

---

## Success Metrics: You'll Know It Works When...

```
✓ Level 1: Installation Complete
  └─ npm install finishes without errors
  └─ npx ng version shows Angular 20.3.7+

✓ Level 2: Dev Server Works
  └─ npm start opens browser automatically
  └─ http://localhost:4200 shows "dov-bear" title

✓ Level 3: Application Visible
  └─ 4 random fortune images displayed
  └─ Images change on page refresh
  └─ No console errors (F12 to check)

✓ Level 4: Interaction Works
  └─ Edit src/styles.css
  └─ Save file
  └─ Browser updates automatically without refresh

✓ Level 5: Advanced Works
  └─ http://localhost:4200/#/?count=8 shows 8 images
  └─ http://localhost:4200/#/?count=1 shows 1 image
  └─ Invalid params show 4 images (default)

✓ Level 6: Production Ready
  └─ npm run build completes successfully
  └─ dist/angular/browser/ folder created
  └─ All assets (JS, CSS, images) present

✓ Level 7: Docker Ready
  └─ docker build -t workshop02:v1 . succeeds
  └─ docker run -p 3000:3000 workshop02:v1 runs
  └─ http://localhost:3000 shows application

✓ Level 8: Kubernetes Ready
  └─ kubectl apply -f k8s/ succeeds
  └─ kubectl get pods -n cadangns shows 3 running
  └─ LoadBalancer IP accessible
```

---

## If Something Goes Wrong

```
Problem                              Quick Fix
──────────────────────────────────────────────────────
"node not found"                    Download from nodejs.org
                                    Restart PowerShell

"npm install fails"                 npm cache clean --force
                                    npm install

"ng command not found"              npm install -g @angular/cli
                                    Restart PowerShell

"Port 4200 in use"                  ng serve --port 4201
                                    Or: taskkill /PID <id> /F

"npm start fails"                   npm install
                                    npm run build
                                    npm start

"Docker build fails"                docker system prune
                                    docker build --no-cache

"kubectl fails"                     kubectl config view
                                    Check cluster connection

"Still stuck?"                      1. Read SETUP.md
                                    2. Run verify-setup.ps1
                                    3. Check ANALYSIS.md
```

---

## Key Takeaways

### The 3-Step Process
```
1. Install Node.js          (5 min)  ← Only external download
2. npm install              (5 min)  ← Downloads everything
3. npm start                (1 min)  ← See it working!

Total: 11 minutes to working application
```

### The 5 Minute Check
```
node --version              # Check Node.js
npm --version               # Check npm
npm install                 # Install deps
npm start                   # Run app
# Open http://localhost:4200 in browser
```

### What You Learned
```
✓ How to install Node.js development environment
✓ How to use npm package manager
✓ How to start Angular development server
✓ How application works (components, routing)
✓ What production deployment looks like
✓ How Docker containerization works (optional)
✓ How Kubernetes orchestration works (optional)
```

---

## Celebration Moment! 🎉

When you see this in your browser:

```
┌──────────────────────────────────────┐
│                                      │
│            dov-bear                  │
│                                      │
│  [Image1]  [Image2]  [Image3]        │
│                                      │
│  [Image4]                            │
│                                      │
└──────────────────────────────────────┘

YOU'VE SUCCESSFULLY SET UP WORKSHOP02! ✨
```

---

## Next Steps After Success

### Short-term (30 min)
- [ ] Edit src/styles.css - change colors
- [ ] Edit src/app/components/main.ts - change DEFAULT_COUNT
- [ ] View dist/ folder - see production build
- [ ] Read COMPONENTS.md - understand the code

### Medium-term (1-2 hours)
- [ ] Read ANALYSIS.md - full architecture
- [ ] Run npm run build - create bundle
- [ ] Install Docker - containerize
- [ ] Build Docker image - docker build

### Long-term (optional)
- [ ] Add new components - ng generate component
- [ ] Add unit tests - write spec files
- [ ] Deploy to Docker - run container
- [ ] Deploy to Kubernetes - kubectl apply
- [ ] Add features - extend application

---

## Final Checklist

```
Before you start:
  [ ] Windows 10 or 11
  [ ] Administrator access
  [ ] 3 GB free disk space
  [ ] 2 GB free RAM
  [ ] Internet connection

Installation:
  [ ] Downloaded Node.js v20 from nodejs.org
  [ ] Ran installer with defaults
  [ ] Restarted PowerShell
  [ ] Verified: node --version
  [ ] Verified: npm --version

Setup:
  [ ] Navigated to Workshop02 folder
  [ ] Ran: npm install (completed without errors)
  [ ] Ran: npm start (browser opened)
  [ ] Saw: "dov-bear" title and images
  [ ] Verified: Query params work (?count=8)
  [ ] Tested: Hot-reload (edit & save file)

Success:
  [ ] Application running on localhost:4200
  [ ] Browser console clear (F12 to check)
  [ ] Random images visible
  [ ] Ready to develop!
```

---

## 🎯 You're All Set!

**You now have:**
- ✅ Complete setup documentation (8 files, 150+ pages)
- ✅ Working Angular 20 application
- ✅ Development server with hot-reload
- ✅ Production build system
- ✅ Docker containerization (optional)
- ✅ Kubernetes deployment (optional)
- ✅ Complete architecture documentation
- ✅ Code component reference

**Start with**: QUICKSTART.md (5-minute read)

**Then run**: npm install && npm start

**Then visit**: http://localhost:4200

🚀 **Happy Coding!** 🚀

---

**Created**: November 12, 2025
**Version**: 1.0
**Status**: ✅ Complete & Ready
