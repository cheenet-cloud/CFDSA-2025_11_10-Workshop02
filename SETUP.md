# Workshop02 Setup Guide

## Prerequisites & Installation

### Step 1: Install Node.js and npm

**Node.js v20+** is required (Angular 20 requires Node.js 18.19+, v20 recommended).

#### Option A: Windows Installer (Recommended for Beginners)

1. Visit: https://nodejs.org/
2. Click **"LTS"** (Long Term Support) - currently v20.x or v22.x
3. Download the Windows Installer (.msi)
4. Run installer with default settings (includes npm automatically)
5. Restart your terminal/PowerShell

#### Option B: Windows Package Manager (winget)

```powershell
# If you have Windows Package Manager installed
winget install OpenJS.NodeJS
```

#### Option C: Chocolatey

```powershell
# If you have Chocolatey installed
choco install nodejs
```

#### Verify Installation

```powershell
node --version      # Should show v20.x.x or higher
npm --version       # Should show 10.x.x or higher
```

---

### Step 2: Install Project Dependencies

Navigate to the Workshop02 directory and install all npm packages:

```powershell
cd c:\Users\asus\OneDrive\Desktop\Container\Workshop02
npm install
```

**What this does**:
- Reads `package.json`
- Downloads Angular CLI, Angular core, RxJS, TypeScript, Karma, Jasmine, and other dependencies
- Creates `node_modules/` folder (~500MB)
- Generates `package-lock.json` (locks dependency versions)

**Expected output**:
```
added XXX packages in Xs
```

**If you see errors**: Try clearing npm cache first:
```powershell
npm cache clean --force
npm install
```

---

### Step 3: Verify Angular CLI

Check if Angular CLI is properly installed:

```powershell
npx ng version
```

**Expected output**:
```
     _                      _                 ____ _     ___
    / \   _ __   __ _ _   _| | __ _ _ __     / ___| |   |_ _|
   / △ \  | '_ \ / _` | | | | |/ _` | '__|   | |   | |    | |
  / ___ \ | | | | (_| | | | | | (_| | |      | |___| |___ | |
 /_/   \_\|_| |_|\__, |\__,_|_|\__,_|_|       \____|_____|___|
                |___/

Angular CLI: 20.3.7
Node: 20.x.x
Package Manager: npm 10.x.x
...
```

If `ng` command is not recognized, you may need to:
1. Install Angular CLI globally:
   ```powershell
   npm install -g @angular/cli
   ```
2. Close and reopen PowerShell

---

### Step 4: Start Development Server

Test the development environment:

```powershell
npm start
```

Or explicitly:

```powershell
ng serve
```

**Expected output**:
```
✔ Compiled successfully.
Application bundle generated successfully. 2.45 MB (2.14 MB gzipped)
...
✔ Local:      http://localhost:4200/
```

**Verify in browser**:
1. Open: http://localhost:4200
2. You should see: **"dov-bear"** (instance name)
3. Try with query param: http://localhost:4200/#/?count=8

**To stop**: Press `Ctrl+C` in PowerShell

---

### Step 5: Build Production Bundle

Create optimized production assets:

```powershell
npm run build
```

**Expected output**:
```
✔ Compiled successfully.
2.45 MB (2.14 MB gzipped)
```

**Output location**: `dist/angular/browser/`

**Files created**:
```
dist/angular/browser/
├── index.html
├── main-XXXXX.js          (application code)
├── polyfills-XXXXX.js     (framework overhead)
├── styles-XXXXX.css       (bundled CSS)
└── images/
    ├── dov0.gif
    ├── dov1.gif
    ...
    └── dov13.gif
```

---

### Step 6: (Optional) Install Docker

For containerization and Kubernetes deployment.

#### Windows Installation

1. **Windows 11 Pro/Enterprise with WSL2** (Recommended):
   - Download: Docker Desktop for Windows
   - https://www.docker.com/products/docker-desktop
   - Enable WSL2 in settings
   - Restart system

2. **Windows Home** (Docker Desktop with WSL2):
   - Same as above but ensure WSL2 is installed first:
     ```powershell
     wsl --install
     ```

3. **Verify Docker**:
   ```powershell
   docker --version          # Should show Docker version
   docker run hello-world    # Should print hello message
   ```

#### Build Docker Image (Optional)

```powershell
# From Workshop02 directory
docker build -t workshop02:v1 .
```

**Expected**:
- Stage 1 (Build): Compiles Angular with Node.js
- Stage 2 (Serve): Copies artifacts to Caddy container
- Final image: ~50-100MB

**Test Docker container**:
```powershell
docker run -p 3000:3000 workshop02:v1
```

Then visit: http://localhost:3000 (may take 2-3 seconds to load)

---

### Step 7: (Optional) Install Kubernetes Tools

For deploying to Kubernetes cluster.

#### kubectl Installation

**Option A: Chocolatey**
```powershell
choco install kubernetes-cli
```

**Option B: Manual Download**
1. Visit: https://kubernetes.io/docs/tasks/tools/
2. Download `kubectl.exe` for Windows
3. Add to `PATH` environment variable

**Verify**:
```powershell
kubectl version --client
```

#### Configure Kubernetes Access

If you have a Kubernetes cluster (local or cloud):

```powershell
# Point to your cluster (example for DigitalOcean)
kubectl config use-context your-cluster-name

# Verify connection
kubectl cluster-info
```

---

## Quick Reference: Common Commands

### Development

```powershell
npm start                   # Start dev server (localhost:4200)
npm run build              # Build for production
npm run watch              # Watch mode (incremental builds)
npm test                   # Run unit tests (if any)
```

### Angular CLI

```powershell
ng serve                   # Dev server
ng build                   # Production build
ng generate component name # Create new component
ng lint                    # Check code quality
```

### Docker

```powershell
docker build -t workshop02:v1 .
docker run -p 3000:3000 workshop02:v1
docker ps                  # List running containers
docker logs <container-id> # View logs
```

### Kubernetes

```powershell
kubectl apply -f k8s/ --validate=false
kubectl get pods -n cadangns
kubectl logs -n cadangns -l app=workshop02
kubectl rollout status deployment/cadang-deploy -n cadangns
```

---

## Troubleshooting

### Issue: "ng: The term 'ng' is not recognized"

**Solution**:
```powershell
# Option 1: Use npx prefix
npx ng serve

# Option 2: Install globally
npm install -g @angular/cli
# Then close/reopen PowerShell
```

### Issue: "Module not found" errors after npm install

**Solution**:
```powershell
rm -r node_modules
npm cache clean --force
npm install
```

### Issue: Port 4200 already in use

**Solution**:
```powershell
# Use different port
ng serve --port 4201

# Or kill process using port 4200
netstat -ano | findstr :4200
taskkill /PID <PID> /F
```

### Issue: Build fails with TypeScript errors

**Solution**:
```powershell
# Check TypeScript version
npx tsc --version

# May need to update
npm install
npm run build
```

### Issue: Docker build fails

**Solution**:
```powershell
# Check Docker is running
docker ps

# Clear build cache
docker build --no-cache -t workshop02:v1 .

# Check file permissions
# Ensure all src/ files are readable
```

---

## Verify Complete Setup

Run this checklist to confirm everything is installed:

```powershell
# 1. Check Node.js/npm
node --version              # Should show v20.x.x+
npm --version               # Should show 10.x.x+

# 2. Check dependencies are installed
Test-Path .\node_modules    # Should show True

# 3. Check Angular CLI
npx ng version              # Should show Angular 20.3.7+

# 4. Build and test
npm run build               # Should complete without errors
Test-Path .\dist            # Should show True

# 5. Optional: Check Docker
docker --version            # Should show version
docker run hello-world      # Should complete successfully

# 6. Optional: Check kubectl
kubectl version --client    # Should show version
```

---

## System Requirements

| Component | Minimum | Recommended |
|-----------|---------|-------------|
| **Node.js** | 18.19.0 | 20.x.x LTS |
| **npm** | 9.0.0 | 10.x.x+ |
| **Disk Space** | 1.5GB | 3GB (with Docker) |
| **RAM** | 2GB | 4GB+ |
| **OS** | Windows 10 | Windows 11 |
| **Docker** | Optional | Recommended |
| **Kubernetes** | Optional | For deployment |

---

## Next Steps After Setup

1. **Development**: 
   ```powershell
   npm start
   # Edit src/app/components/main.ts
   # Changes auto-reload in browser
   ```

2. **Build for Production**:
   ```powershell
   npm run build
   # Deploy dist/angular/browser/ files
   ```

3. **Docker Deployment**:
   ```powershell
   docker build -t workshop02:v1 .
   docker run -p 3000:3000 workshop02:v1
   ```

4. **Kubernetes Deployment**:
   ```powershell
   kubectl apply -f k8s/ --validate=false
   kubectl get svc cadang-svc -n cadangns -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
   ```

---

## Additional Resources

- **Angular Documentation**: https://angular.dev
- **TypeScript Handbook**: https://www.typescriptlang.org/docs/
- **Angular CLI Guide**: https://angular.dev/tools/cli
- **Karma Test Runner**: https://karma-runner.github.io/
- **Docker Documentation**: https://docs.docker.com/
- **Kubernetes Documentation**: https://kubernetes.io/docs/

---

## Support & Debugging

If you encounter issues:

1. **Check error messages carefully** - they usually indicate the problem
2. **Review logs**: Most tools output detailed logs
3. **Clear cache**: `npm cache clean --force` often helps
4. **Update packages**: `npm install` or `npm update`
5. **Restart IDE**: Sometimes VS Code needs restart after npm changes
6. **Check the ANALYSIS.md** for architectural details

---

Generated: November 12, 2025
For: Workshop02 Angular 20 + Caddy + Kubernetes Application
