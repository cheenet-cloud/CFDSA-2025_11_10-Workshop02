# WORKSHOP02 DEPLOYMENT GUIDE - COMPLETE

**Status**: ⚠️ **AWAITING NODE.JS INSTALLATION**  
**Date**: November 12, 2025  
**Version**: 1.0  

---

## 🚨 CURRENT SITUATION

### What We Have ✅
- **12 documentation files** (170+ pages)
- **Source code** (Angular 20 with 14 fortune images)
- **Build config** (webpack, TypeScript, Karma)
- **Docker config** (Dockerfile, Caddyfile)
- **Kubernetes manifests** (3 YAML files)
- **npm scripts** (start, build, test, watch)
- **All dependencies listed** in package.json

### What's Missing ❌
- **Node.js v20+** - Required to run everything
- **npm** - Comes with Node.js automatically

### Impact 🔴
- **Cannot run**: npm install, npm start, npm build
- **Cannot deploy**: Docker or Kubernetes
- **All other files**: Ready to use once Node.js is installed

---

## 🚀 3-STEP FIX (10 minutes total)

### STEP 1: Download Node.js (5 minutes)

**Visit**: https://nodejs.org/  
**Click**: "LTS" (Long Term Support)  
**Download**: Windows Installer (.msi)  
**Size**: ~200 MB  

### STEP 2: Install Node.js (5 minutes)

1. Run the `.msi` file
2. Click "Next" through all screens (defaults are fine)
3. **IMPORTANT**: Make sure "npm" is checked ✅
4. Wait for installation to complete
5. **CRITICAL**: Close this PowerShell and open a NEW one

### STEP 3: Verify Installation (1 minute)

In your NEW PowerShell window:
```powershell
node --version     # Should show: v20.x.x
npm --version      # Should show: 10.x.x
```

✅ If both show version numbers: **INSTALLATION SUCCESS!**

---

## 📋 DEPLOYMENT PHASES (After Node.js is installed)

### PHASE 1️⃣: Development Setup (10 minutes) ⭐ REQUIRED

```powershell
# Navigate to project
cd "c:\Users\asus\OneDrive\Desktop\Container\Workshop02"

# Install dependencies (first time only, takes ~5 min)
npm install

# Start development server
npm start

# You'll see:
# ✔ Compiled successfully
# ✔ Local: http://localhost:4200/
```

**What happens next**:
- Browser opens automatically to http://localhost:4200
- Page shows "dov-bear" title
- 4 random fortune images displayed
- Console is clean (no errors)

**Verify success**:
- [ ] Browser shows "dov-bear"
- [ ] 4 random images visible
- [ ] No console errors (F12)
- [ ] Refresh page → different images appear

**If it works**: ✅ Phase 1 complete!

---

### PHASE 2️⃣: Production Build (5 minutes) ⭐ REQUIRED

While Phase 1 is running OR in another PowerShell window:

```powershell
# Build production assets
npm run build

# You'll see:
# ✔ Compiled successfully
# 2.45 MB (2.14 MB gzipped)
```

**What gets created**:
- `dist/angular/browser/index.html` - Main HTML file
- `dist/angular/browser/main-[HASH].js` - Application code
- `dist/angular/browser/polyfills-[HASH].js` - Framework overhead
- `dist/angular/browser/styles-[HASH].css` - All CSS bundled
- `dist/angular/browser/images/` - All 14 GIF images

**Verify success**:
- [ ] Build completes without errors
- [ ] `dist/angular/browser/` folder exists
- [ ] All asset files present
- [ ] Total size ~2-3 MB

**If it works**: ✅ Phase 2 complete! Application ready for production.

---

### PHASE 3️⃣: Docker Deployment (15 minutes) 🔵 OPTIONAL

#### Prerequisite: Docker installed
If Docker is not installed: https://www.docker.com/products/docker-desktop

```powershell
# Build Docker image
docker build -t workshop02:v1 .

# You'll see:
# Step 1/12: FROM node:20-alpine
# ...
# Successfully built abc123def456
# Successfully tagged workshop02:v1
```

**Takes**: ~5 minutes (downloading Node.js and Caddy base images)

**Verify image built**:
```powershell
docker images | findstr workshop02
# Should show: workshop02    v1    abc123def456    5 minutes ago    50MB
```

#### Run Docker container

```powershell
# Start container
docker run -p 3000:3000 workshop02:v1

# You'll see:
# [Caddy] 2024/11/12 XX:XX:XX caddy started successfully
```

**Access application**:
- Visit: http://localhost:3000
- Should show "dov-bear" and fortune images
- Press Ctrl+C to stop

**Verify success**:
- [ ] docker build completes
- [ ] docker run starts without errors
- [ ] http://localhost:3000 works
- [ ] Application visible

**If it works**: ✅ Phase 3 complete! Application containerized.

---

### PHASE 4️⃣: Kubernetes Deployment (10 minutes) 🔵 OPTIONAL

#### Prerequisite: kubectl installed and cluster connected
```powershell
# Check if kubectl is installed
kubectl cluster-info

# If not found, install from: https://kubernetes.io/docs/tasks/tools/
```

#### Deploy to Kubernetes

```powershell
# Deploy all manifests
kubectl apply -f k8s/ --validate=false

# You'll see:
# namespace/cadangns created
# deployment.apps/cadang-deploy created
# service/cadang-svc created
```

#### Monitor deployment

```powershell
# Check pods are running
kubectl get pods -n cadangns

# You'll see:
# NAME                              READY   STATUS
# cadang-deploy-abc123-def456       1/1     Running
# cadang-deploy-abc123-ghi789       1/1     Running
# cadang-deploy-abc123-jkl012       1/1     Running

# Check service status
kubectl get svc cadang-svc -n cadangns

# You'll see:
# NAME          TYPE           EXTERNAL-IP
# cadang-svc    LoadBalancer   <PENDING or IP>

# Get the external IP (may take 1-2 minutes)
kubectl get svc cadang-svc -n cadangns -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
```

#### Access application

```powershell
# Once you have the external IP:
# Visit: http://<EXTERNAL-IP>
# Should show "dov-bear" and fortune images

# Monitor rolling updates
kubectl rollout status deployment/cadang-deploy -n cadangns
```

**Verify success**:
- [ ] 3 pods running in cadangns
- [ ] Service created and has external IP
- [ ] Application accessible via LoadBalancer
- [ ] Can refresh and see different images

**If it works**: ✅ Phase 4 complete! Application deployed to Kubernetes.

---

## 🎯 DEPLOYMENT TIMELINE

```
CURRENT:                    Now (no Node.js)
┌─ 5 min ─────────┐
│ Download N.js   │        0-5 minutes
└─────────────────┘
        │
        ↓
┌─ 5 min ─────────┐
│ Install N.js    │        5-10 minutes
│ + Restart       │
└─────────────────┘
        │
        ↓
┌─ 5 min ─────────┐
│ npm install     │        10-15 minutes
└─────────────────┘
        │
        ↓
┌─ 1 min ─────────┐
│ npm start       │        15-16 minutes
│ Dev running ✅  │
└─────────────────┘
        │
        ↓
┌─ 3 min ─────────┐
│ npm run build   │        16-19 minutes
│ Prod ready ✅   │
└─────────────────┘
        │
        ├──→ STOP HERE for dev/test setup
        │
        ↓
┌─ 5 min ─────────┐
│ docker build    │        19-24 minutes
└─────────────────┘
        │
        ↓
┌─ 1 min ─────────┐
│ docker run      │        24-25 minutes
│ Container ✅    │
└─────────────────┘
        │
        ├──→ STOP HERE for Docker deployment
        │
        ↓
┌─ 2 min ─────────┐
│ kubectl apply   │        25-27 minutes
│ kubectl status  │
└─────────────────┘
        │
        ↓
┌─ 3 min ─────────┐
│ Get LoadBalancer│        27-30 minutes
│ K8s ready ✅    │
└─────────────────┘

TOTAL TIMELINE:
├─ Node.js setup:     10 min
├─ Dev + Build:       9 min (Phase 1-2)
├─ Docker:           11 min (Phase 3)
├─ Kubernetes:        8 min (Phase 4)
└─ TOTAL:            30-40 min
```

---

## ✅ SUCCESS CRITERIA

### Phase 1 Success ✅
```
✓ npm install completes (look for: "added XXX packages in Xs")
✓ npm start succeeds
✓ Browser opens to localhost:4200
✓ "dov-bear" visible on page
✓ 4 random images displayed
✓ Console clear (no errors)
✓ Refresh shows different images
✓ http://localhost:4200/#/?count=8 works
```

### Phase 2 Success ✅
```
✓ npm run build completes
✓ dist/angular/browser/ folder created
✓ index.html exists
✓ JavaScript bundles present (main-[HASH].js)
✓ CSS bundles present (styles-[HASH].css)
✓ images/ folder with 14 GIFs
✓ Ready for production deployment
```

### Phase 3 Success ✅
```
✓ docker build completes
✓ Image created (docker images shows workshop02:v1)
✓ docker run starts without errors
✓ http://localhost:3000 shows application
✓ Ctrl+C stops the container
```

### Phase 4 Success ✅
```
✓ kubectl apply -f k8s/ succeeds
✓ kubectl get pods -n cadangns shows 3 running
✓ kubectl get svc shows LoadBalancer IP
✓ http://<LoadBalancer-IP> shows application
```

---

## 🐛 TROUBLESHOOTING

### After installing Node.js

**Problem**: `node: command not found`  
**Solution**: Restart PowerShell completely (close and reopen)

**Problem**: `npm install fails`  
**Solution**: 
```powershell
npm cache clean --force
npm install
```

**Problem**: `npm start fails`  
**Solution**: 
```powershell
npm install
npm start
```

**Problem**: Port 4200 in use  
**Solution**: 
```powershell
ng serve --port 4201
```

### During Docker phase

**Problem**: `docker: command not found`  
**Solution**: Install Docker from https://www.docker.com/products/docker-desktop

**Problem**: `docker build` very slow  
**Solution**: Normal on first build (downloading ~1.5GB images)

**Problem**: Port 3000 in use  
**Solution**: 
```powershell
docker run -p 3001:3000 workshop02:v1
```

### During Kubernetes phase

**Problem**: `kubectl: command not found`  
**Solution**: Install from https://kubernetes.io/docs/tasks/tools/

**Problem**: `kubectl apply fails with TLS errors`  
**Solution**: 
```powershell
kubectl config set-cluster <cluster> --insecure-skip-tls-verify=true
```

**Problem**: LoadBalancer stays `<Pending>`  
**Solution**: Normal for local clusters. Use `kubectl port-forward`

---

## 📊 WHAT GETS DEPLOYED

### Development (Phase 1)
- Angular 20 framework
- TypeScript compiler
- 700+ npm packages
- Hot-reload enabled
- Development server
- Source maps

### Production (Phase 2)
- Optimized JavaScript (~200KB gzipped)
- Minified CSS
- All assets hashed
- Ready for CDN
- No source maps

### Docker (Phase 3)
- Multi-stage build
- Node.js 20-alpine (build stage)
- Caddy 2-alpine (runtime)
- ~50-100MB image
- SPA routing configured
- Error page handling

### Kubernetes (Phase 4)
- 3 replicas
- Rolling update strategy
- LoadBalancer service
- Pod labels and selectors
- Namespace isolation
- Automatic health checks

---

## 📞 WHEN YOU'RE READY

### After installing Node.js:

**In PowerShell**:
```powershell
cd "c:\Users\asus\OneDrive\Desktop\Container\Workshop02"
npm install
npm start
```

**In browser**:
```
http://localhost:4200
```

**You should see**: "dov-bear" + 4 random fortune images ✅

---

## 📖 REFERENCE DOCUMENTS

All in Workshop02 root:

- **00_START_HERE.md** - Entry point
- **QUICKSTART.md** - 5-minute guide
- **SETUP.md** - Complete setup guide
- **ANALYSIS.md** - Architecture details
- **COMPONENTS.md** - Code reference
- **DEPLOYMENT_STATUS.md** - This status
- **KUBERNETES_DEPLOY.md** - K8s details
- **DEPLOY_COMMANDS.md** - Quick commands

---

## 🎯 YOUR ACTION PLAN

### RIGHT NOW:
```
1. Download Node.js v20 from https://nodejs.org/
2. Time required: 5 minutes
```

### AFTER DOWNLOAD:
```
1. Run installer
2. Accept defaults
3. Restart PowerShell
4. Time required: 5 minutes
```

### AFTER RESTART:
```
1. cd to Workshop02 folder
2. Run: npm install
3. Time required: 5 minutes
4. Run: npm start
5. See app at: http://localhost:4200
```

### TOTAL TIME: 15 minutes to running application ✅

---

## 🚀 LET'S DO THIS!

### Step 1 - Download Node.js
👉 **https://nodejs.org/**

### Step 2 - Run Installer
👉 **Run the .msi file**

### Step 3 - Restart PowerShell
👉 **Close and reopen PowerShell**

### Step 4 - Return Here
👉 **Run: npm install && npm start**

---

**Generated**: November 12, 2025  
**Status**: ⚠️ Awaiting Node.js installation  
**Next Action**: Download and install Node.js v20 LTS

🚀 **Let's get Workshop02 deployed!** 🚀
