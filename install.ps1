# Workshop02 Installation Script
# This script automates the installation of all required components

param(
    [switch]$SkipDocker = $false,
    [switch]$SkipKubernetes = $false
)

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "Workshop02 Setup & Installation Script" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# Function to check if command exists
function Test-CommandExists {
    param($command)
    $null = Get-Command $command -ErrorAction SilentlyContinue
    return $?
}

# Function to print success
function Write-Success {
    param($message)
    Write-Host "✓ $message" -ForegroundColor Green
}

# Function to print error
function Write-Error-Custom {
    param($message)
    Write-Host "✗ $message" -ForegroundColor Red
}

# Function to print info
function Write-Info {
    param($message)
    Write-Host "→ $message" -ForegroundColor Yellow
}

# ===========================
# 1. Check Node.js and npm
# ===========================
Write-Host ""
Write-Host "1. Checking Node.js and npm..." -ForegroundColor Cyan

if (Test-CommandExists node) {
    $nodeVersion = node --version
    Write-Success "Node.js is installed: $nodeVersion"
} else {
    Write-Error-Custom "Node.js is NOT installed"
    Write-Host ""
    Write-Host "To install Node.js:" -ForegroundColor Yellow
    Write-Host "  1. Visit: https://nodejs.org/" -ForegroundColor Yellow
    Write-Host "  2. Download v20.x LTS" -ForegroundColor Yellow
    Write-Host "  3. Run installer with default settings" -ForegroundColor Yellow
    Write-Host "  4. Restart PowerShell" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "OR use Windows Package Manager:" -ForegroundColor Yellow
    Write-Host "  winget install OpenJS.NodeJS" -ForegroundColor Yellow
    Write-Host ""
    exit 1
}

if (Test-CommandExists npm) {
    $npmVersion = npm --version
    Write-Success "npm is installed: $npmVersion"
} else {
    Write-Error-Custom "npm is NOT installed"
    exit 1
}

# ===========================
# 2. Install npm dependencies
# ===========================
Write-Host ""
Write-Host "2. Installing npm dependencies..." -ForegroundColor Cyan

if (Test-Path "node_modules") {
    Write-Info "node_modules already exists, skipping npm install"
} else {
    Write-Host "Running: npm install" -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Error-Custom "npm install failed"
        exit 1
    }
    Write-Success "npm dependencies installed"
}

# ===========================
# 3. Check Angular CLI
# ===========================
Write-Host ""
Write-Host "3. Checking Angular CLI..." -ForegroundColor Cyan

Write-Host "Running: npx ng version" -ForegroundColor Yellow
$ngOutput = & npx ng version 2>&1
if ($LASTEXITCODE -eq 0) {
    $ngVersion = $ngOutput | Select-String "Angular CLI:" | Select-Object -First 1
    Write-Success "Angular CLI is working: $ngVersion"
} else {
    Write-Error-Custom "Angular CLI check failed"
    Write-Host "Trying to install globally..." -ForegroundColor Yellow
    npm install -g @angular/cli
    Write-Success "Angular CLI installed globally"
}

# ===========================
# 4. Build production bundle
# ===========================
Write-Host ""
Write-Host "4. Building production bundle..." -ForegroundColor Cyan

if (Test-Path "dist") {
    Write-Info "dist/ already exists, skipping build (run 'npm run build' to rebuild)"
} else {
    Write-Host "Running: npm run build" -ForegroundColor Yellow
    npm run build
    if ($LASTEXITCODE -ne 0) {
        Write-Error-Custom "npm run build failed"
        exit 1
    }
    Write-Success "Production build complete"
}

# ===========================
# 5. Check Docker (optional)
# ===========================
Write-Host ""
Write-Host "5. Checking Docker..." -ForegroundColor Cyan

if ($SkipDocker) {
    Write-Info "Docker check skipped (use -SkipDocker to enable)"
} else {
    if (Test-CommandExists docker) {
        $dockerVersion = docker --version
        Write-Success "Docker is installed: $dockerVersion"
        
        Write-Host ""
        Write-Host "Docker container build available:" -ForegroundColor Yellow
        Write-Host "  docker build -t workshop02:v1 ." -ForegroundColor Yellow
        Write-Host "  docker run -p 3000:3000 workshop02:v1" -ForegroundColor Yellow
    } else {
        Write-Error-Custom "Docker is NOT installed (optional)"
        Write-Host ""
        Write-Host "To install Docker:" -ForegroundColor Yellow
        Write-Host "  1. Visit: https://www.docker.com/products/docker-desktop" -ForegroundColor Yellow
        Write-Host "  2. Download Docker Desktop for Windows" -ForegroundColor Yellow
        Write-Host "  3. Run installer" -ForegroundColor Yellow
        Write-Host "  4. Restart system" -ForegroundColor Yellow
        Write-Host ""
    }
}

# ===========================
# 6. Check kubectl (optional)
# ===========================
Write-Host ""
Write-Host "6. Checking Kubernetes tools..." -ForegroundColor Cyan

if ($SkipKubernetes) {
    Write-Info "Kubernetes check skipped"
} else {
    if (Test-CommandExists kubectl) {
        $kubectlVersion = kubectl version --client --output=json 2>$null | ConvertFrom-Json
        Write-Success "kubectl is installed: v$($kubectlVersion.clientVersion.major).$($kubectlVersion.clientVersion.minor)"
        
        Write-Host ""
        Write-Host "Kubernetes deployment available:" -ForegroundColor Yellow
        Write-Host "  kubectl apply -f k8s/ --validate=false" -ForegroundColor Yellow
        Write-Host "  kubectl get pods -n cadangns" -ForegroundColor Yellow
    } else {
        Write-Error-Custom "kubectl is NOT installed (optional)"
        Write-Host ""
        Write-Host "To install kubectl:" -ForegroundColor Yellow
        Write-Host "  Option 1 - Chocolatey:" -ForegroundColor Yellow
        Write-Host "    choco install kubernetes-cli" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "  Option 2 - Manual:" -ForegroundColor Yellow
        Write-Host "    Visit: https://kubernetes.io/docs/tasks/tools/" -ForegroundColor Yellow
        Write-Host ""
    }
}

# ===========================
# Summary
# ===========================
Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "✓ Node.js and npm installed" -ForegroundColor Green
Write-Host "✓ Dependencies installed (node_modules/)" -ForegroundColor Green
Write-Host "✓ Angular CLI available" -ForegroundColor Green
if (Test-Path "dist") {
    Write-Host "✓ Production build created (dist/)" -ForegroundColor Green
}
Write-Host ""

Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host ""
Write-Host "  1. Start development server:" -ForegroundColor Yellow
Write-Host "     npm start" -ForegroundColor White
Write-Host "     Then open: http://localhost:4200" -ForegroundColor White
Write-Host ""
Write-Host "  2. Build for production:" -ForegroundColor Yellow
Write-Host "     npm run build" -ForegroundColor White
Write-Host ""
Write-Host "  3. Run tests (if implemented):" -ForegroundColor Yellow
Write-Host "     npm test" -ForegroundColor White
Write-Host ""

if (Test-CommandExists docker) {
    Write-Host "  4. Build Docker image:" -ForegroundColor Yellow
    Write-Host "     docker build -t workshop02:v1 ." -ForegroundColor White
    Write-Host "     docker run -p 3000:3000 workshop02:v1" -ForegroundColor White
    Write-Host ""
}

if (Test-CommandExists kubectl) {
    Write-Host "  5. Deploy to Kubernetes:" -ForegroundColor Yellow
    Write-Host "     kubectl apply -f k8s/ --validate=false" -ForegroundColor White
    Write-Host ""
}

Write-Host "For more information, see SETUP.md" -ForegroundColor Cyan
Write-Host ""

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "Workshop02 Ready for Development!" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
