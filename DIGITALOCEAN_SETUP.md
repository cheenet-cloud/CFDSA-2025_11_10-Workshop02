# DIGITALOCEAN KUBERNETES CLUSTER CONNECTION GUIDE

**Date**: November 12, 2025  
**Status**: ⚠️ **kubeconfig NOT CONFIGURED**

---

## 🔴 CURRENT STATUS

```
kubectl installed:     ✅ v1.34.1
kubeconfig present:    ❌ NOT FOUND at C:\Users\asus\.kube\config
Cluster context:       ❌ NONE AVAILABLE
Connection status:     ❌ UNABLE TO CONNECT TO CLUSTER
```

---

## 🔗 YOUR DIGITALOCEAN CLUSTER

```
Cluster URL:   https://cloud.digitalocean.com/kubernetes/clusters/ea0560fc-d5ad-4c50-b31e-99b12639f136?i=cd91c7
Cluster ID:    ea0560fc-d5ad-4c50-b31e-99b12639f136
Status:        WAITING FOR KUBECONFIG
```

---

## 📋 SETUP STEPS

### Step 1: Download kubeconfig from DigitalOcean Dashboard

1. **Log in to DigitalOcean**: https://cloud.digitalocean.com
2. **Navigate to Kubernetes**: Left sidebar → Kubernetes
3. **Select your cluster**: `ea0560fc-d5ad-4c50-b31e-99b12639f136`
4. **Download kubeconfig**:
   - Click "Actions" (top right)
   - Select "Download Config"
   - Save the file

### Step 2: Install kubeconfig Locally

After downloading the kubeconfig file from DigitalOcean:

```powershell
# Create .kube directory if it doesn't exist
New-Item -ItemType Directory -Path "$env:USERPROFILE\.kube" -Force | Out-Null

# Copy the downloaded config file
# (Replace path/to/downloaded/config with actual path)
Copy-Item "path/to/downloaded/config" "$env:USERPROFILE\.kube\config" -Force

# Verify
kubectl config get-contexts
kubectl cluster-info
```

### Step 3: Verify Connection

```powershell
# Check current context
kubectl config current-context

# List all contexts
kubectl config get-contexts

# Get cluster info
kubectl cluster-info

# List nodes
kubectl get nodes
```

---

## 🔧 DOCTL (DigitalOcean CLI) - Alternative Method

### Install doctl

```powershell
# Install via scoop
scoop install doctl

# OR via choco
choco install doctl

# OR download manually from: https://github.com/digitalocean/doctl/releases
```

### Configure doctl with API Token

```powershell
# Initialize doctl with your DigitalOcean API token
doctl auth init

# You'll be prompted for your API token (generate one at: https://cloud.digitalocean.com/account/api/tokens)
```

### Download kubeconfig via doctl

```powershell
# Get cluster name/ID
doctl kubernetes cluster list

# Download kubeconfig
doctl kubernetes cluster kubeconfig save ea0560fc-d5ad-4c50-b31e-99b12639f136

# This automatically saves to: C:\Users\asus\.kube\config
```

### Verify with doctl

```powershell
# List clusters
doctl kubernetes cluster list

# Get cluster details
doctl kubernetes cluster get ea0560fc-d5ad-4c50-b31e-99b12639f136

# List nodes
doctl kubernetes node list ea0560fc-d5ad-4c50-b31e-99b12639f136
```

---

## 📊 CONNECTIVITY WORKFLOW

```
┌──────────────────────────────────────────────────┐
│  DigitalOcean Dashboard                          │
│  (https://cloud.digitalocean.com)                │
└────────────────────┬─────────────────────────────┘
                     │
                     ├─ Download kubeconfig
                     │  (Actions → Download Config)
                     ▼
┌──────────────────────────────────────────────────┐
│  Local File: C:\Users\asus\.kube\config          │
│  Contains: Cluster URL, CA cert, Auth token      │
└────────────────────┬─────────────────────────────┘
                     │
                     ├─ kubectl reads config
                     │  (for cluster connection)
                     ▼
┌──────────────────────────────────────────────────┐
│  kubectl Commands                                │
│  ✓ kubectl get pods                              │
│  ✓ kubectl apply -f k8s/                         │
│  ✓ kubectl get svc                               │
└──────────────────────────────────────────────────┘
```

---

## 🔑 API TOKEN GENERATION

To use `doctl`, you need a DigitalOcean API token:

1. **Log in**: https://cloud.digitalocean.com
2. **Account Settings**: Click profile icon (top right) → Settings
3. **API Tokens**: Left sidebar → API Tokens
4. **Create New Token**:
   - Name: "Workshop02 kubectl"
   - Select scopes: Check all boxes (or at minimum: read/write Kubernetes)
   - Expiration: 90 days (or custom)
   - Click "Create Token"
5. **Copy the token** (you won't see it again)
6. **Use with doctl**:
   ```powershell
   doctl auth init
   # Paste your token when prompted
   ```

---

## 🚀 QUICK SETUP (Fastest Path)

### Option A: Using doctl (Recommended)

```powershell
# 1. Install doctl
scoop install doctl

# 2. Authenticate
doctl auth init
# Paste your API token when prompted

# 3. Download kubeconfig
doctl kubernetes cluster kubeconfig save ea0560fc-d5ad-4c50-b31e-99b12639f136

# 4. Verify
kubectl cluster-info
kubectl get nodes
```

### Option B: Manual Download

```powershell
# 1. Download kubeconfig from DigitalOcean Dashboard
# 2. Create .kube directory
mkdir $env:USERPROFILE\.kube

# 3. Copy config file
Copy-Item "C:\Users\asus\Downloads\config" "$env:USERPROFILE\.kube\config"

# 4. Verify
kubectl config get-contexts
kubectl cluster-info
```

---

## ✅ VERIFICATION CHECKLIST

After configuring kubeconfig, verify with:

```powershell
# ✓ Check kubeconfig exists
Test-Path "$env:USERPROFILE\.kube\config"

# ✓ List contexts
kubectl config get-contexts

# ✓ Get current context
kubectl config current-context

# ✓ Connect to cluster
kubectl cluster-info

# ✓ List nodes
kubectl get nodes

# ✓ List namespaces
kubectl get namespaces

# ✓ Create test pod
kubectl run test-pod --image=nginx --restart=Never
kubectl get pods

# ✓ Clean up
kubectl delete pod test-pod
```

---

## 🎯 DEPLOY WORKSHOP02 TO DIGITALOCEAN CLUSTER

Once kubeconfig is configured:

### Deploy with kubectl

```powershell
# Create namespace
kubectl create namespace workshop02

# Deploy manifests
kubectl apply -f k8s/ -n workshop02

# Check status
kubectl get pods -n workshop02
kubectl get svc -n workshop02

# Get LoadBalancer IP
kubectl get svc -n workshop02 -o jsonpath='{.items[0].status.loadBalancer.ingress[0].ip}'

# Access application
# http://<LoadBalancer-IP>
```

### Deploy with Helm

```powershell
# Create namespace
kubectl create namespace workshop02

# Install Helm chart
helm install workshop02 ./workshop02-chart -n workshop02

# Check status
helm list -n workshop02
helm status workshop02 -n workshop02

# Access application
kubectl get svc -n workshop02
# http://<LoadBalancer-IP>
```

---

## 🔐 SECURITY BEST PRACTICES

1. **Protect kubeconfig**:
   ```powershell
   # Restrict file permissions
   $acl = Get-Acl "$env:USERPROFILE\.kube\config"
   $acl.SetAccessRuleProtection($true, $false)
   Set-Acl "$env:USERPROFILE\.kube\config" $acl
   ```

2. **Don't commit kubeconfig to git**:
   ```
   # Add to .gitignore
   .kube/
   ~/.kube/config
   kubeconfig.yaml
   ```

3. **Rotate API tokens regularly**:
   - Generate new tokens monthly
   - Delete old tokens in DigitalOcean Dashboard

4. **Use RBAC**:
   - Create service accounts with limited permissions
   - Use role-based access control for CI/CD

---

## 🐛 TROUBLESHOOTING

### "Unable to connect to the server"
```powershell
# Verify kubeconfig exists
Test-Path "$env:USERPROFILE\.kube\config"

# Check context
kubectl config current-context

# Switch context if multiple
kubectl config use-context <context-name>

# Test connection
kubectl cluster-info
```

### "connection refused"
```powershell
# Verify cluster is running in DigitalOcean Dashboard
# Try switching VPN/network if behind firewall

# Get detailed error
kubectl cluster-info dump
```

### "permission denied"
```powershell
# Check kubeconfig permissions
Get-Acl "$env:USERPROFILE\.kube\config" | Select-Object -ExpandProperty Access

# Verify API token is valid
doctl auth list
```

### "contexts empty"
```powershell
# Kubeconfig not found or not set
$env:KUBECONFIG
# Should point to ~/.kube/config

# Copy kubeconfig again from DigitalOcean
```

---

## 📚 USEFUL COMMANDS

```powershell
# View kubeconfig
kubectl config view

# Set context
kubectl config use-context <context-name>

# Get cluster details
kubectl cluster-info dump

# List all resources
kubectl get all -A

# Get events
kubectl get events -A

# Describe cluster
kubectl describe node
```

---

## 🔗 RESOURCES

- **DigitalOcean Kubernetes Docs**: https://docs.digitalocean.com/products/kubernetes/
- **doctl GitHub**: https://github.com/digitalocean/doctl
- **kubectl Docs**: https://kubernetes.io/docs/reference/kubectl/
- **DigitalOcean API Token**: https://cloud.digitalocean.com/account/api/tokens

---

## ⏭️ NEXT STEPS

1. **Generate DigitalOcean API Token** (if using doctl):
   - Go to: https://cloud.digitalocean.com/account/api/tokens
   - Create a new token with Kubernetes read/write access

2. **Download kubeconfig** (choose one method):
   - Option A: Use doctl (automated): `doctl kubernetes cluster kubeconfig save <cluster-id>`
   - Option B: Download manually from DigitalOcean Dashboard

3. **Verify connection**:
   ```powershell
   kubectl cluster-info
   kubectl get nodes
   ```

4. **Deploy Workshop02**:
   ```powershell
   kubectl apply -f k8s/ --validate=false
   kubectl get svc -n cadangns
   ```

---

## ✅ COMPLETION STATUS

| Task | Status | Action |
|------|--------|--------|
| kubectl installed | ✅ v1.34.1 | Ready |
| Helm installed | ✅ v3.19.0 | Ready |
| kubeconfig configured | ❌ NOT YET | ⬇️ Follow steps above |
| Cluster connected | ❌ NOT YET | ⬇️ Depends on kubeconfig |
| Workshop02 deployed | ❌ BLOCKED | ⬇️ Blocked by connection |

---

**Your DigitalOcean cluster is ready for deployment once kubeconfig is configured!** 🚀

**Generated**: November 12, 2025  
**Status**: Awaiting kubeconfig configuration
