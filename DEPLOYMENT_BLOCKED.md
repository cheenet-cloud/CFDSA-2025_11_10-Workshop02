# ⚠️ DEPLOYMENT BLOCKED - Node.js Required

**Status**: ❌ Cannot proceed - Node.js not installed  
**Date**: November 12, 2025  
**Issue**: npm and Node.js are not available in system PATH

---

## 🛑 WHAT'S BLOCKING DEPLOYMENT

Node.js v20+ (with npm) is **REQUIRED** to run and deploy Workshop02.

Currently: **NOT INSTALLED**

```
Error: 'node' is not recognized as a command
Error: 'npm' is not recognized as a command
```

---

## ✅ SOLUTION: Install Node.js First

### Step 1: Download Node.js v20 LTS

**Visit**: https://nodejs.org/

1. Click: **"LTS"** (Long Term Support - v20.x)
2. Download: **Windows Installer (.msi)**
3. File size: ~200 MB
4. Time to download: 2-5 minutes

### Step 2: Run Installer

1. Run the downloaded `.msi` file
2. Click **"Next"** through all steps (defaults are fine)
3. **Important**: Make sure "npm" is checked (it's default)
4. Wait for installation to complete (~5 minutes)
5. **CRITICAL**: Restart PowerShell after installation!

### Step 3: Verify Installation

After **restarting PowerShell**, run:

```powershell
node --version    # Should show: v20.x.x
npm --version     # Should show: 10.x.x
```

If you see version numbers, installation was **successful** ✅

### Step 4: Return Here

Once Node.js is installed and PowerShell is restarted, you can:
1. Navigate back to Workshop02 folder
2. Run the deployment commands

---

## 🚀 AFTER INSTALLING NODE.JS

### Quick Deployment (3 steps)

```powershell
# 1. Install dependencies (first time only, ~5 minutes)
npm install

# 2. Start development server
npm start

# 3. Open browser
#    http://localhost:4200
#    You'll see "dov-bear" and fortune images ✅
```

---

## 📦 ALTERNATIVE: Automated Installation

If you have **Chocolatey** or **Windows Package Manager**:

```powershell
# Using Windows Package Manager (if installed)
winget install OpenJS.NodeJS

# OR using Chocolatey (if installed)
choco install nodejs
```

---

## ⏱️ Timeline

```
Current:          System check (0 min)
Next 5 min:       Download Node.js
Next 5 min:       Install Node.js  
Next 1 min:       Restart PowerShell
Next 5 min:       npm install (dependencies)
Next 1 min:       npm start (dev server)
Next 2 min:       Application visible
────────────────────────────────────
TOTAL:            ~19 minutes to running application
```

---

## 📖 DOCUMENTATION

For complete setup instructions, see:
- **00_START_HERE.md** - Starting guide
- **QUICKSTART.md** - 5-minute quick start
- **SETUP.md** - Detailed installation steps

---

## ✅ WHEN YOU'RE READY

After installing Node.js and restarting PowerShell:

1. Navigate to Workshop02 folder
2. Run: `npm install`
3. Run: `npm start`
4. Deployment will proceed automatically

---

**Next Action**: Download and install Node.js v20 from https://nodejs.org/

**Don't forget**: Restart PowerShell after installation!

---

Generated: November 12, 2025
