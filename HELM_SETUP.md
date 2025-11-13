# HELM INSTALLATION & SETUP GUIDE

**Date**: November 12, 2025  
**Status**: ✅ **INSTALLED**

---

## ✅ INSTALLATION COMPLETE

### Helm v3.19.0 Successfully Installed

```
Installation Method:  Manual download & extract (no admin required)
Location:             C:\Users\asus\AppData\Local\Programs\Helm\windows-amd64
Binary:               helm.exe
Version:              v3.19.0
Status:               ✅ Ready to use
```

---

## 🚀 QUICK START

### Verify Installation
```powershell
helm version
```

**Expected Output**:
```
version.BuildInfo{Version:"v3.19.0", GitCommit:"3d8990f0836691f0229297773f354259..."}
```

### Common Helm Commands

```powershell
# List installed releases
helm list

# Search for a chart
helm search repo prometheus

# Install a chart
helm install my-release prometheus-community/prometheus

# Upgrade a release
helm upgrade my-release prometheus-community/prometheus

# Uninstall a release
helm uninstall my-release

# Show chart values
helm show values prometheus-community/prometheus

# Lint a chart
helm lint ./my-chart

# Create a new chart
helm create my-app
```

---

## 📋 HELM ARCHITECTURE

### What is Helm?

Helm is the **package manager for Kubernetes**. It helps you:
- ✅ Package applications as Charts
- ✅ Manage complex Kubernetes deployments
- ✅ Simplify version control
- ✅ Enable template reuse
- ✅ Automate rollbacks and upgrades

### Key Concepts

| Concept | Description |
|---------|-------------|
| **Chart** | A Helm package (templates + values) |
| **Repository** | A collection of charts |
| **Release** | An instance of a chart deployed in the cluster |
| **Values** | Configuration data that customizes charts |
| **Template** | Kubernetes manifest with template variables |

---

## 📚 COMMON USE CASES

### 1. Deploy Workshop02 with Helm (Not yet charted)

Currently, Workshop02 uses plain `kubectl apply -f k8s/`. To use Helm:

```powershell
# Create a Helm chart for Workshop02
helm create workshop02-chart

# Deploy with Helm
helm install workshop02 ./workshop02-chart -n workshop02 --create-namespace

# Check status
helm status workshop02 -n workshop02

# List releases
helm list -n workshop02
```

### 2. Add Helm Repositories

```powershell
# Add common repositories
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add stable https://charts.helm.sh/stable
helm repo add jetstack https://charts.jetstack.io

# Update repositories
helm repo update

# List repositories
helm repo list
```

### 3. Install Popular Applications

```powershell
# PostgreSQL (database)
helm install my-postgres bitnami/postgresql -n databases --create-namespace

# Prometheus (monitoring)
helm install my-prometheus prometheus-community/prometheus -n monitoring --create-namespace

# Grafana (dashboards)
helm install my-grafana bitnami/grafana -n monitoring

# Ingress NGINX
helm install nginx-ingress ingress-nginx/ingress-nginx -n ingress-nginx --create-namespace

# Cert-Manager (TLS certificates)
helm install cert-manager jetstack/cert-manager -n cert-manager --create-namespace
```

---

## 🔧 HELM WITH WORKSHOP02

### Current Setup
- **Deployment**: Plain YAML files in `k8s/`
- **Method**: `kubectl apply -f k8s/`
- **Status**: ✅ Working

### Converting to Helm (Optional)

If you want to use Helm for Workshop02:

```powershell
# Create a Helm chart structure
helm create workshop02-chart

# This creates:
# workshop02-chart/
# ├── Chart.yaml
# ├── values.yaml
# └── templates/
#     ├── deployment.yaml
#     ├── service.yaml
#     └── ...
```

### Example Chart.yaml for Workshop02

```yaml
apiVersion: v2
name: workshop02
description: A Helm chart for Workshop02 Angular application
type: application
version: 1.0.0
appVersion: "1.0"
maintainers:
  - name: Workshop Team
    email: team@workshop.local
keywords:
  - angular
  - kubernetes
  - docker
```

### Example values.yaml for Workshop02

```yaml
# Default values for workshop02
replicaCount: 3

image:
  repository: workshop02
  tag: "v1"
  pullPolicy: IfNotPresent

service:
  type: LoadBalancer
  port: 80
  targetPort: 3000

deployment:
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxUnavailable: 1
      maxSurge: 1

resources:
  limits:
    cpu: 500m
    memory: 512Mi
  requests:
    cpu: 250m
    memory: 256Mi

autoscaling:
  enabled: false
  minReplicas: 1
  maxReplicas: 10
```

---

## 🎯 USEFUL HELM COMMANDS

### Chart Management

```powershell
# Create a new chart
helm create mychart

# Package a chart
helm package ./mychart

# Lint a chart for errors
helm lint ./mychart

# Dry-run a chart (see what would be deployed)
helm install release-name ./mychart --dry-run --debug
```

### Release Management

```powershell
# Install a release
helm install my-release bitnami/postgresql

# Install with custom values
helm install my-release bitnami/postgresql -f custom-values.yaml

# Upgrade a release
helm upgrade my-release bitnami/postgresql

# Rollback to previous release
helm rollback my-release 1

# Get release status
helm status my-release

# Get release history
helm history my-release

# Uninstall a release
helm uninstall my-release
```

### Repository Management

```powershell
# Add a repository
helm repo add myrepo https://charts.example.com

# Update repository cache
helm repo update

# List repositories
helm repo list

# Remove a repository
helm repo remove myrepo

# Search in repositories
helm search repo postgresql
```

### Values & Templates

```powershell
# Show default values
helm show values bitnami/postgresql

# Show all chart information
helm show chart bitnami/postgresql

# Get values from a deployed release
helm get values my-release

# Get rendered manifests
helm get manifest my-release
```

---

## 📊 WORKSHOP02 + KUBERNETES + HELM WORKFLOW

```
┌─────────────────────────────────────────────────────┐
│  Source Code (src/)                                 │
│  Docker Image (workshop02:v1)                       │
└──────────────────┬──────────────────────────────────┘
                   │
        ┌──────────┴──────────┐
        │                     │
        ▼                     ▼
┌─────────────────┐    ┌──────────────────┐
│  kubectl apply  │    │   helm install   │
│  (Current)      │    │   (Optional)     │
└────────┬────────┘    └────────┬─────────┘
         │                      │
         └──────────┬───────────┘
                    │
                    ▼
        ┌──────────────────────┐
        │  Kubernetes Cluster  │
        │  - 3 pods running    │
        │  - LoadBalancer IP   │
        │  - Service routing   │
        └──────────────────────┘
```

---

## 🌐 NEXT STEPS

### Option 1: Use kubectl (Current - No Helm needed)
```powershell
kubectl apply -f k8s/ --validate=false
kubectl get pods -n cadangns
```

### Option 2: Convert to Helm Chart (Optional)
```powershell
helm create workshop02-chart
# Modify templates/ to match current k8s/ files
helm install workshop02 ./workshop02-chart -n workshop02 --create-namespace
```

### Option 3: Deploy Other Applications with Helm
```powershell
# Add Helm repositories
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update

# Install an application
helm install my-app bitnami/postgresql -n databases --create-namespace
```

---

## 📖 USEFUL RESOURCES

- **Official Helm Docs**: https://helm.sh/docs/
- **Helm Charts Hub**: https://artifacthub.io/
- **Chart Repository**: https://github.com/helm/charts
- **Bitnami Charts**: https://bitnami.com/stacks/helm
- **Helm Best Practices**: https://helm.sh/docs/chart_best_practices/

---

## ⚙️ ENVIRONMENT INFO

```
OS:                   Windows 10/11
Helm Version:         v3.19.0
Installation Path:    C:\Users\asus\AppData\Local\Programs\Helm\windows-amd64
Helm Binary:          helm.exe
Kubernetes:           Ready (kubectl available)
Docker:               Ready (docker installed)
```

---

## 🎯 KUBERNETES DEPLOYMENT OPTIONS

| Method | Tools | Complexity | Best For |
|--------|-------|-----------|----------|
| **kubectl apply** | kubectl | Low | Simple apps, static config |
| **Helm** | helm + kubectl | Medium | Reusable charts, versions |
| **Kustomize** | kustomize + kubectl | Medium | Template customization |
| **GitOps** | Flux/ArgoCD + git | High | CI/CD pipelines |

---

## ✅ INSTALLATION VERIFICATION

```powershell
# Verify Helm is in PATH
helm version

# Expected output:
# version.BuildInfo{Version:"v3.19.0", ...}

# Check Kubernetes connectivity
kubectl cluster-info

# List Helm repositories
helm repo list
```

---

## 🐛 TROUBLESHOOTING

### "helm: command not found"
```powershell
# Add to current session
$env:PATH = "C:\Users\asus\AppData\Local\Programs\Helm\windows-amd64;$env:PATH"
helm version
```

### Helm can't connect to Kubernetes
```powershell
# Verify kubectl works
kubectl cluster-info

# Check kubeconfig
kubectl config current-context

# List contexts
kubectl config get-contexts
```

### Chart validation errors
```powershell
# Lint your chart
helm lint ./mychart

# Dry-run to see what would be deployed
helm install my-release ./mychart --dry-run --debug
```

---

## 📝 NEXT DEPLOYMENT STEP

**To deploy Workshop02 to Kubernetes**, you can now use either:

### Option A: kubectl (Current - Recommended)
```powershell
kubectl apply -f k8s/ --validate=false
kubectl get pods -n cadangns
kubectl get svc cadang-svc -n cadangns
```

### Option B: Helm (If you convert to Helm chart)
```powershell
helm install workshop02 ./workshop02-chart -n workshop02 --create-namespace
helm list -n workshop02
```

---

**Helm v3.19.0 is ready for use!** 🚀

**Generated**: November 12, 2025  
**Installation Status**: ✅ Complete
