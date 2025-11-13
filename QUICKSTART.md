# Workshop02 Quick Start Guide

## ⚡ 5-Minute Quick Start

### Prerequisites
- **Windows 10/11** with PowerShell
- **Administrator access** (recommended)
- **~2GB free disk space**

### Installation

#### Step 1: Install Node.js (5 minutes)

**Download from**: https://nodejs.org/ (v20.x LTS)

Or use Windows Package Manager:
```powershell
winget install OpenJS.NodeJS
```

Then **restart PowerShell**.

#### Step 2: Install Dependencies (3-5 minutes)

```powershell
cd c:\Users\asus\OneDrive\Desktop\Container\Workshop02
npm install
```

#### Step 3: Run Development Server (1 minute)

```powershell
npm start
```

Expected output:
```
✔ Compiled successfully.
...
✔ Local:      http://localhost:4200/
```

**Open browser**: http://localhost:4200

---

## 🚀 What You Can Do Now

### 1. View the Application

- **URL**: http://localhost:4200
- **Shows**: "dov-bear" title + 4 random fortune images
- **Refresh**: See different random images each time

### 2. Test Query Parameters

```
http://localhost:4200/#/?count=8
http://localhost:4200/#/?count=1
http://localhost:4200/#/?count=14
```

### 3. Edit and Hot-Reload

Edit any file in `src/` and save:
```
src/app/components/main.ts
src/styles.css
src/app/components/main.html
```

Browser automatically reloads with changes ✨

### 4. Build for Production

```powershell
npm run build
```

Creates optimized files in `dist/angular/browser/`

---

## 📁 Important Files to Know

| File | Purpose |
|------|---------|
| `src/app/components/main.ts` | Main component (reads query params, calls rnd() function) |
| `src/app/components/main.html` | Template (displays images with @for loop) |
| `src/app/utils.ts` | rnd() function (Fisher-Yates shuffle) |
| `src/styles.css` | Global styling |
| `caddy/Caddyfile` | Web server config |
| `k8s/deployment.yaml` | Kubernetes deployment config |
| `public/images/` | 14 fortune GIF images |

---

## 🔧 Common Commands

```powershell
# Development
npm start                    # Start dev server
npm run build               # Build production
npm run watch               # Watch mode
npm test                    # Run tests

# Angular CLI (requires 'ng' or 'npx ng')
ng serve                    # Same as npm start
ng build                    # Same as npm run build
ng generate component name  # Create new component

# Troubleshooting
npm cache clean --force     # Clear npm cache
rm -r node_modules          # Delete dependencies
npm install                 # Reinstall
```

---

## 🐳 Docker Setup (Optional)

### Install Docker

Download from: https://www.docker.com/products/docker-desktop

### Build Container

```powershell
docker build -t workshop02:v1 .
```

### Run Container

```powershell
docker run -p 3000:3000 workshop02:v1
```

Then visit: http://localhost:3000

---

## ☸️ Kubernetes Deployment (Optional)

### Prerequisites
- Docker image built and pushed to registry
- kubectl installed and connected to cluster

### Deploy

```powershell
kubectl apply -f k8s/ --validate=false
```

### Monitor

```powershell
kubectl rollout status deployment/cadang-deploy -n cadangns
kubectl get svc cadang-svc -n cadangns
```

---

## ❌ Troubleshooting

### "node not found"
```powershell
# Install Node.js from https://nodejs.org/
# Then restart PowerShell
```

### "npm install" fails
```powershell
npm cache clean --force
npm install
```

### "Port 4200 in use"
```powershell
# Use different port
ng serve --port 4201

# Or kill existing process
netstat -ano | findstr :4200
taskkill /PID <PID> /F
```

### "ng: command not found"
```powershell
# Use npx prefix
npx ng serve

# Or install globally
npm install -g @angular/cli
# Restart PowerShell
```

---

## 📚 Learn More

- **SETUP.md** - Detailed installation guide
- **ANALYSIS.md** - Complete architecture analysis
- **README.md** - Angular CLI defaults
- **Angular Docs** - https://angular.dev

---

## What's Next?

### ✅ You've Installed:
- ✓ Node.js v20+
- ✓ npm (package manager)
- ✓ Angular CLI (build tools)
- ✓ Angular 20 framework
- ✓ TypeScript compiler
- ✓ Karma test runner
- ✓ Project dependencies

### 🎯 You Can Now:
- ✓ Edit component code and see changes instantly
- ✓ Build for production deployment
- ✓ Run tests (when implemented)
- ✓ Create Docker containers
- ✓ Deploy to Kubernetes

### 🛠️ Try These Tasks:
1. Edit `src/styles.css` - change h1 color
2. Edit `src/app/components/main.ts` - change DEFAULT_COUNT to 8
3. Edit `src/app/components/main.html` - add CSS class
4. Run `npm run build` - create production bundle
5. Build Docker image - containerize the app

---

**Happy coding!** 🎉

---

Generated: November 12, 2025
For: Workshop02 Angular 20 + Caddy + Kubernetes Application
