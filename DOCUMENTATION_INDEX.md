# Workshop02 Documentation Index

Welcome to Workshop02! This document provides a roadmap to all setup and reference documentation.

## 📋 Quick Navigation

### 🚀 Getting Started (Start Here!)

1. **[QUICKSTART.md](QUICKSTART.md)** (5-10 minutes)
   - Fastest way to get up and running
   - Node.js installation via installer or winget
   - One-line setup: `npm install && npm start`
   - Verify in browser: http://localhost:4200

2. **[SETUP.md](SETUP.md)** (30 minutes - Detailed)
   - Step-by-step installation instructions
   - Node.js, npm, Angular CLI setup
   - Development server, production build
   - Docker and Kubernetes setup (optional)
   - Comprehensive troubleshooting guide

3. **[SYSTEM_REQUIREMENTS.md](SYSTEM_REQUIREMENTS.md)** (15 minutes - Verification)
   - Check if your system meets requirements
   - Verification checklist with commands
   - Automated PowerShell verification script
   - Disk space and RAM requirements
   - Supported browsers and tools

### 📚 Learning Resources

4. **[ANALYSIS.md](ANALYSIS.md)** (60 minutes - Deep Dive)
   - Complete architecture analysis
   - How the application works
   - Data flow and component communication
   - Build and deployment pipeline
   - Performance characteristics
   - Security considerations
   - 18 detailed sections with diagrams

5. **[COMPONENTS.md](COMPONENTS.md)** (30 minutes - Code Reference)
   - Component specifications
   - App component (root)
   - Main component (logic)
   - rnd() utility function
   - Routing configuration
   - Styling architecture
   - Data models and interfaces
   - Testing examples

6. **[.github/copilot-instructions.md](.github/copilot-instructions.md)** (AI Agents)
   - Instructions for AI coding agents
   - Architecture patterns
   - Critical workflows
   - Project conventions
   - Kubernetes deployment notes

### 🛠️ Installation & Tools

7. **[install.ps1](install.ps1)** (Automated)
   - PowerShell installation script
   - Automated component checking
   - Dependency installation
   - Build verification
   - Optional Docker/Kubernetes setup

### 📖 Original Documentation

8. **[README.md](README.md)**
   - Angular CLI defaults
   - Basic ng commands reference
   - Development server info
   - Building and testing

---

## 🎯 Setup Paths by Use Case

### Path 1: Development Only (10 minutes)

```powershell
# 1. Install Node.js v20
#    Download from https://nodejs.org/ (or: winget install OpenJS.NodeJS)

# 2. Install dependencies
npm install

# 3. Start dev server
npm start

# 4. Open browser
#    http://localhost:4200
```

**Files to read**: QUICKSTART.md

---

### Path 2: Full Development + Docker (30 minutes)

```powershell
# 1. Complete Path 1 above

# 2. Install Docker
#    https://www.docker.com/products/docker-desktop

# 3. Build Docker image
docker build -t workshop02:v1 .

# 4. Run container
docker run -p 3000:3000 workshop02:v1

# 5. Open browser
#    http://localhost:3000
```

**Files to read**: QUICKSTART.md, SETUP.md (Docker section)

---

### Path 3: Full Stack (Development + Docker + Kubernetes) (45 minutes)

```powershell
# 1. Complete Path 2 above

# 2. Install kubectl
#    https://kubernetes.io/docs/tasks/tools/

# 3. Connect to cluster
kubectl config use-context your-cluster

# 4. Deploy
kubectl apply -f k8s/ --validate=false

# 5. Monitor
kubectl rollout status deployment/cadang-deploy -n cadangns
```

**Files to read**: QUICKSTART.md, SETUP.md, KUBERNETES_DEPLOY.md

---

### Path 4: Understanding Architecture (60 minutes)

```
Read in this order:
1. QUICKSTART.md         (5 min)  - Understand what the app does
2. COMPONENTS.md        (30 min) - Understand the code
3. ANALYSIS.md          (20 min) - Understand the full stack
4. .github/copilot-instructions.md (5 min) - Best practices
```

**Outcome**: Deep understanding of design decisions and architecture

---

## 📁 Documentation Files Summary

| File | Purpose | Time | Level |
|------|---------|------|-------|
| **QUICKSTART.md** | Get running ASAP | 5 min | Beginner |
| **SETUP.md** | Complete installation guide | 30 min | Beginner |
| **SYSTEM_REQUIREMENTS.md** | Verify your system | 15 min | Beginner |
| **ANALYSIS.md** | Full architecture analysis | 60 min | Intermediate |
| **COMPONENTS.md** | Code component reference | 30 min | Intermediate |
| **.github/copilot-instructions.md** | AI agent guide | - | Advanced |
| **install.ps1** | Automated setup script | - | Automation |
| **README.md** | Angular CLI reference | 10 min | Reference |

---

## ✅ Verification Checklist

After setup, verify everything works:

```powershell
# 1. Check installations
node --version          # Should be v20.x.x+
npm --version           # Should be 10.x.x+
npx ng version          # Should show Angular 20.3.7+

# 2. Verify project structure
Test-Path .\node_modules       # True
Test-Path .\dist               # True (after first build)
Test-Path .\src\app\app.ts     # True

# 3. Test development server
npm start
# Browser: http://localhost:4200 → Should show "dov-bear" and images

# 4. Test production build (optional)
npm run build
Test-Path .\dist\angular\browser\index.html  # True

# 5. Test Docker (optional)
docker build -t workshop02:v1 .
docker run -p 3000:3000 workshop02:v1
# Browser: http://localhost:3000 → Should show app
```

---

## 🚨 If You Get Stuck

### Problem: Node.js not found

**Solution**: 
- Download from https://nodejs.org/ (v20 LTS)
- Run installer with default settings
- Restart PowerShell

### Problem: npm install fails

**Solution**:
```powershell
npm cache clean --force
npm install
```

### Problem: Port 4200 already in use

**Solution**:
```powershell
ng serve --port 4201
```

### Problem: Build fails

**Solution**:
```powershell
npm run build --verbose
# Check error messages carefully
```

### Problem: Can't find more help

**Check these resources**:
1. SYSTEM_REQUIREMENTS.md (Troubleshooting section)
2. SETUP.md (Troubleshooting section)
3. ANALYSIS.md (Integration Points section)
4. Angular docs: https://angular.dev

---

## 📊 Project Statistics

| Metric | Value |
|--------|-------|
| **Components** | 2 (App, Main) |
| **Services** | 0 |
| **Utilities** | 1 (rnd function) |
| **Routes** | 2 ('' and '**') |
| **TypeScript files** | ~10 |
| **Template files** | 3 |
| **CSS files** | 3 |
| **Images** | 14 GIFs |
| **Lines of code** | ~150 (logic only) |
| **Config files** | 10+ |
| **Total setup time** | 10-45 min (depends on path) |
| **Disk space required** | ~1.5-3GB |
| **RAM required** | 2-4GB |

---

## 🔧 Common Commands Reference

### Development

```powershell
npm start                   # Start dev server (localhost:4200)
npm run build              # Build for production
npm run watch              # Watch mode (incremental)
npm test                   # Run tests (if configured)

ng serve                   # Same as npm start
ng build                   # Same as npm run build
ng generate component x    # Create new component
```

### Docker

```powershell
docker build -t workshop02:v1 .       # Build image
docker run -p 3000:3000 workshop02:v1 # Run container
docker ps                             # List containers
docker images                         # List images
docker logs <id>                      # View logs
docker rm <id>                        # Delete container
docker rmi <image>                    # Delete image
```

### Kubernetes

```powershell
kubectl apply -f k8s/ --validate=false
kubectl get pods -n cadangns
kubectl logs -n cadangns -l app=workshop02
kubectl describe pod <name> -n cadangns
kubectl rollout status deployment/cadang-deploy -n cadangns
kubectl rollout undo deployment/cadang-deploy -n cadangns
kubectl delete namespace cadangns
```

### Utilities

```powershell
npm install                # Install dependencies
npm update                 # Update packages
npm audit                  # Check for vulnerabilities
npm cache clean --force    # Clear cache

.\install.ps1              # Run setup script
.\verify-setup.ps1         # Verify installation
```

---

## 📚 External Resources

### Official Documentation
- **Angular**: https://angular.dev
- **TypeScript**: https://www.typescriptlang.org/docs/
- **Node.js**: https://nodejs.org/docs/
- **npm**: https://docs.npmjs.com/
- **Docker**: https://docs.docker.com/
- **Kubernetes**: https://kubernetes.io/docs/

### Learning Materials
- **Angular Tutorial**: https://angular.dev/tutorials
- **TypeScript Handbook**: https://www.typescriptlang.org/docs/handbook/
- **Docker Getting Started**: https://docs.docker.com/get-started/
- **Kubernetes Basics**: https://kubernetes.io/docs/tutorials/kubernetes-basics/

### Tools
- **VS Code**: https://code.visualstudio.com/
- **Chrome DevTools**: https://developer.chrome.com/docs/devtools/
- **Postman**: https://www.postman.com/ (optional, for API testing)

---

## 🎓 Learning Outcomes

After completing setup and reading the documentation, you'll understand:

### Knowledge
- ✓ How modern Angular applications are structured
- ✓ Standalone component pattern (Angular 20)
- ✓ Client-side routing with hash-based navigation
- ✓ Fisher-Yates shuffle algorithm
- ✓ TypeScript strict mode and static typing
- ✓ Multi-stage Docker builds
- ✓ Kubernetes rolling update deployments

### Skills
- ✓ Install and configure Node.js/npm
- ✓ Use Angular CLI for development
- ✓ Write and test Angular components
- ✓ Build production-ready applications
- ✓ Containerize with Docker
- ✓ Deploy with Kubernetes
- ✓ Monitor and debug applications

### Best Practices
- ✓ Component-driven architecture
- ✓ Dependency injection
- ✓ Build optimization and budgets
- ✓ Infrastructure as code
- ✓ Containerization principles
- ✓ Rolling update strategies

---

## 🎯 Next Steps

1. **Immediate**: Follow QUICKSTART.md to get running
2. **Short-term**: Read COMPONENTS.md to understand the code
3. **Medium-term**: Study ANALYSIS.md for deep understanding
4. **Long-term**: Modify and extend the application

---

## 📞 Support

If you encounter issues:

1. **Check the relevant section** in SETUP.md or SYSTEM_REQUIREMENTS.md
2. **Run the verification script**: `.\verify-setup.ps1`
3. **Review ANALYSIS.md** for architectural context
4. **Check error messages** - they usually indicate the problem
5. **Search online** - most issues have solutions on Stack Overflow
6. **Read official documentation** - Angular, TypeScript, Docker, Kubernetes

---

## 📝 Document Maintenance

All documentation files are located in the Workshop02 root directory:

```
Workshop02/
├── QUICKSTART.md                      # Quick start guide
├── SETUP.md                           # Detailed setup
├── SYSTEM_REQUIREMENTS.md             # Requirements & verification
├── ANALYSIS.md                        # Full architecture
├── COMPONENTS.md                      # Code components reference
├── DOCUMENTATION_INDEX.md             # This file
├── install.ps1                        # Setup script
├── .github/
│   └── copilot-instructions.md        # AI agent instructions
└── README.md                          # Angular CLI defaults
```

---

**Version**: 1.0
**Last Updated**: November 12, 2025
**For**: Workshop02 Angular 20 + Caddy + Kubernetes Application
**Status**: Complete and Ready for Use

---

## 🎉 You're All Set!

Everything you need to:
- ✓ Install the project
- ✓ Understand the architecture
- ✓ Develop features
- ✓ Deploy to production

**Start with QUICKSTART.md!**

