# Workshop02 System Requirements Check

This script verifies that your system meets all requirements for Workshop02.

## System Requirements

### Minimum (Development Only)
- **OS**: Windows 10 (Build 18363+)
- **CPU**: 2 cores
- **RAM**: 2GB free
- **Storage**: 3GB free
- **Node.js**: v18.19.0+
- **npm**: v9.0.0+

### Recommended (Full Stack)
- **OS**: Windows 11 Pro/Enterprise
- **CPU**: 4+ cores
- **RAM**: 8GB free
- **Storage**: 10GB free
- **Node.js**: v20.x LTS
- **npm**: v10.x+
- **Docker**: Latest (for containerization)
- **WSL2**: Latest (for Docker on Windows)
- **kubectl**: Latest (for Kubernetes)

## Verification Checklist

Run these commands in PowerShell to verify your setup:

### 1. Check Operating System
```powershell
# Windows version
Get-ComputerInfo | Select-Object OsName, OsVersion

# Expected: Windows 11 or Windows 10 (Build 18363+)
```

### 2. Check System Resources
```powershell
# Available RAM
Get-ComputerInfo | Select-Object CsTotalPhysicalMemory
# Divide by 1GB to get GB amount

# Available Disk Space
Get-Volume | Select-Object DriveLetter, SizeRemaining, Size

# Expected: At least 3GB free space
```

### 3. Check Node.js Installation
```powershell
node --version              # Should be v20.x.x or higher
npm --version               # Should be 10.x.x or higher
npm list -g --depth=0       # List global packages
```

### 4. Check Project Setup
```powershell
# Navigate to project
cd c:\Users\asus\OneDrive\Desktop\Container\Workshop02

# Verify files exist
Test-Path .\package.json        # Should be True
Test-Path .\angular.json        # Should be True
Test-Path .\src                 # Should be True
Test-Path .\k8s                 # Should be True

# Check dependencies
Test-Path .\node_modules        # Should be True after npm install
```

### 5. Check Angular CLI
```powershell
npx ng version
# Expected: Angular CLI 20.3.7 or later
# Angular 20.3.0 or later
# TypeScript 5.9.2 or later
```

### 6. Check Build System
```powershell
# Try a test build
npm run build

# Check output
Test-Path .\dist\angular\browser   # Should be True
Test-Path .\dist\angular\browser\index.html   # Should be True
```

### 7. Check Docker (Optional)
```powershell
docker --version                # Docker version
docker ps                       # List running containers
docker images                   # List available images
```

### 8. Check Kubernetes (Optional)
```powershell
kubectl version --client        # kubectl version
kubectl cluster-info            # If connected to cluster
kubectl config current-context  # Current context
```

## Automated Verification Script

Copy this PowerShell script and save as `verify-setup.ps1`:

```powershell
# Workshop02 Setup Verification Script

Write-Host "Workshop02 System Requirements Check" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

$allPassed = $true

# Function to check command
function Check-Command {
    param($name, $command)
    
    $exists = Get-Command $command -ErrorAction SilentlyContinue
    if ($exists) {
        try {
            $version = & $command --version 2>&1 | Select-Object -First 1
            Write-Host "✓ $name installed: $version" -ForegroundColor Green
            return $true
        } catch {
            Write-Host "✓ $name found but version check failed" -ForegroundColor Yellow
            return $true
        }
    } else {
        Write-Host "✗ $name NOT found" -ForegroundColor Red
        return $false
    }
}

# Function to check file
function Check-File {
    param($path, $description)
    
    if (Test-Path $path) {
        Write-Host "✓ $description exists" -ForegroundColor Green
        return $true
    } else {
        Write-Host "✗ $description NOT found: $path" -ForegroundColor Red
        return $false
    }
}

# Check Node.js and npm
Write-Host "Checking Runtime Environment..." -ForegroundColor Cyan
if (-not (Check-Command "Node.js" "node")) { $allPassed = $false }
if (-not (Check-Command "npm" "npm")) { $allPassed = $false }

Write-Host ""
Write-Host "Checking Project Structure..." -ForegroundColor Cyan
if (-not (Check-File "package.json" "package.json")) { $allPassed = $false }
if (-not (Check-File "angular.json" "angular.json")) { $allPassed = $false }
if (-not (Check-File "src" "src/ directory")) { $allPassed = $false }
if (-not (Check-File "k8s" "k8s/ directory")) { $allPassed = $false }
if (-not (Check-File "public/images" "public/images/ directory")) { $allPassed = $false }

Write-Host ""
Write-Host "Checking Dependencies..." -ForegroundColor Cyan
if (Test-Path "node_modules") {
    Write-Host "✓ node_modules/ exists" -ForegroundColor Green
} else {
    Write-Host "✗ node_modules/ NOT found - run 'npm install'" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Checking Angular CLI..." -ForegroundColor Cyan
if (Check-Command "Angular CLI" "ng") {
    # Already checked
} else {
    Write-Host "  Try: npm install -g @angular/cli" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Checking Optional Tools..." -ForegroundColor Cyan
Check-Command "Docker" "docker" | Out-Null
Check-Command "kubectl" "kubectl" | Out-Null

Write-Host ""
Write-Host "Checking Disk Space..." -ForegroundColor Cyan
$volume = Get-Volume | Where-Object { $_.DriveLetter -eq 'C' }
$freeGB = [math]::Round($volume.SizeRemaining / 1GB, 2)
$totalGB = [math]::Round($volume.Size / 1GB, 2)
Write-Host "Available Space: $freeGB GB / $totalGB GB total" -ForegroundColor Yellow

if ($freeGB -lt 1) {
    Write-Host "✗ WARNING: Less than 1GB free space" -ForegroundColor Red
    $allPassed = $false
} else {
    Write-Host "✓ Sufficient disk space" -ForegroundColor Green
}

Write-Host ""
Write-Host "Checking RAM..." -ForegroundColor Cyan
$ramGB = [math]::Round((Get-ComputerInfo).CsTotalPhysicalMemory / 1GB, 2)
Write-Host "Total RAM: $ramGB GB" -ForegroundColor Yellow

if ($ramGB -lt 2) {
    Write-Host "✗ WARNING: Less than 2GB RAM (minimum requirement)" -ForegroundColor Red
    $allPassed = $false
} else {
    Write-Host "✓ Sufficient RAM" -ForegroundColor Green
}

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
if ($allPassed) {
    Write-Host "✓ All required components are installed!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next: Run 'npm start' to start development server" -ForegroundColor Green
} else {
    Write-Host "✗ Some components are missing or need installation" -ForegroundColor Red
    Write-Host ""
    Write-Host "See SETUP.md for installation instructions" -ForegroundColor Yellow
}
Write-Host "====================================" -ForegroundColor Cyan
```

### Running the Verification Script

```powershell
# Save above script as verify-setup.ps1, then run:
.\verify-setup.ps1

# Or run directly:
powershell -ExecutionPolicy Bypass -File verify-setup.ps1
```

## Disk Space Requirements

| Component | Size | Notes |
|-----------|------|-------|
| Node.js | 200MB | Runtime |
| npm packages | 500MB | node_modules/ |
| Angular build | 100MB | dist/ |
| Source code | 5MB | src/ |
| **Total** | **~1GB** | Development only |
| Docker image | 50-100MB | Optional |
| **With Docker** | **~1.5GB** | Full stack |

**Note**: First build takes longer; subsequent builds are faster due to caching.

## RAM Usage During Build

| Task | RAM Usage | Duration |
|------|-----------|----------|
| npm install | 200-300MB | 2-5 min |
| ng serve (dev) | 300-500MB | Ongoing |
| ng build | 400-600MB | 2-3 min |
| Docker build | 800MB-1GB | 3-5 min |

## Network Requirements

You'll need internet access for:
- npm install (download packages)
- First ng serve (optional updates)
- Docker build (base images)
- Kubernetes deployments (pulling images)

**Estimated bandwidth**: 200-500MB for initial setup

## Supported Browsers

The application runs in:
- ✓ Chrome 90+
- ✓ Edge 90+
- ✓ Firefox 88+
- ✓ Safari 14+

For development, Chrome is recommended (best debugging tools).

## Next Steps

1. Run verification script: `.\verify-setup.ps1`
2. Address any missing components using SETUP.md
3. Run `npm start` to verify everything works
4. Visit http://localhost:4200 in browser

---

Generated: November 12, 2025
