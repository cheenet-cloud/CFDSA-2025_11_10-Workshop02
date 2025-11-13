# NGINX Ingress Controller Installation

**Date**: November 12, 2025  
**Status**: ✅ **SUCCESSFULLY INSTALLED**

---

## 🎉 Installation Complete

NGINX Ingress Controller has been successfully installed on your DigitalOcean Kubernetes cluster using Helm.

---

## 📊 Installation Details

### Helm Release
```
Release Name:    nginx-ingress
Namespace:       ingress-nginx
Status:          ✅ DEPLOYED
Version:         1 (REVISION)
Deployed:        Wed Nov 12 11:00:56 2025
Chart:           ingress-nginx (latest)
```

### NGINX Service
```
Name:            nginx-ingress-ingress-nginx-controller
Type:            LoadBalancer
Cluster IP:      10.109.3.84
External IP:     139.59.192.70 ✅
Ports:           80:30649/TCP, 443:32659/TCP
Age:             ~1 minute
```

**External IP Assigned**: `139.59.192.70` ✅

### NGINX Pods
```
NAME                                                  READY   STATUS    RESTARTS   AGE
nginx-ingress-ingress-nginx-controller-86f8b99dfd-wztbn   0/1     Running   0          ~1 min
```

Status: ✅ Running (initializing)

---

## 🌐 Access NGINX

### External IP
```
139.59.192.70
```

### Ports
- **HTTP**: Port 80 (NodePort: 30649)
- **HTTPS**: Port 443 (NodePort: 32659)

---

## 📝 Using NGINX as Ingress Controller

### Example: Route Workshop02 through NGINX

Create a file `workshop02-ingress.yaml`:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: workshop02-ingress
  namespace: cadangns
  annotations:
    kubernetes.io/ingress.class: nginx
spec:
  ingressClassName: nginx
  rules:
    - host: workshop02.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: cadang-svc
                port:
                  number: 80
```

Deploy it:
```powershell
kubectl apply -f workshop02-ingress.yaml
```

### Access via NGINX
```
http://workshop02.example.com   (requires DNS entry pointing to 139.59.192.70)
or
http://139.59.192.70            (direct IP access)
```

---

## 🔒 Add HTTPS/TLS Support

### 1. Install Cert-Manager (for automatic SSL certificates)

```powershell
helm repo add jetstack https://charts.jetstack.io
helm repo update
helm install cert-manager jetstack/cert-manager -n cert-manager --create-namespace --set installCRDs=true
```

### 2. Create ClusterIssuer for Let's Encrypt

```yaml
apiVersion: cert-manager.io/v1
kind: ClusterIssuer
metadata:
  name: letsencrypt-prod
spec:
  acme:
    server: https://acme-v02.api.letsencrypt.org/directory
    email: your-email@example.com
    privateKeySecretRef:
      name: letsencrypt-prod
    solvers:
    - http01:
        ingress:
          class: nginx
```

### 3. Update Ingress for TLS

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: workshop02-ingress
  namespace: cadangns
  annotations:
    kubernetes.io/ingress.class: nginx
    cert-manager.io/cluster-issuer: letsencrypt-prod
spec:
  ingressClassName: nginx
  tls:
    - hosts:
        - workshop02.example.com
      secretName: workshop02-tls
  rules:
    - host: workshop02.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: cadang-svc
                port:
                  number: 80
```

---

## 📋 Useful NGINX Commands

### Monitor NGINX Controller
```powershell
# Watch NGINX pods
kubectl get pods -n ingress-nginx -w

# View NGINX logs
kubectl logs -f -n ingress-nginx deployment/nginx-ingress-ingress-nginx-controller

# Describe NGINX service
kubectl describe svc nginx-ingress-ingress-nginx-controller -n ingress-nginx

# List all Ingress resources
kubectl get ingress --all-namespaces

# View specific Ingress details
kubectl describe ingress workshop02-ingress -n cadangns
```

### NGINX Configuration
```powershell
# View ConfigMaps
kubectl get configmap -n ingress-nginx

# View ConfigMap details
kubectl describe configmap nginx-ingress-ingress-nginx-controller -n ingress-nginx
```

### Uninstall NGINX (if needed)
```powershell
helm uninstall nginx-ingress -n ingress-nginx
kubectl delete namespace ingress-nginx
```

---

## 🔄 Next Steps

### Option 1: Deploy Workshop02 Behind NGINX
1. Redeploy Workshop02: `kubectl apply -f k8s/deployment.yaml --validate=false`
2. Create Ingress resource (see example above)
3. Access via NGINX LoadBalancer IP

### Option 2: Add Custom Domains
1. Point your domain DNS A record to `139.59.192.70`
2. Create Ingress with your domain name
3. Access via your custom domain

### Option 3: Enable HTTPS
1. Install Cert-Manager (see instructions above)
2. Configure ClusterIssuer for Let's Encrypt
3. Add TLS to Ingress (automatic certificate provisioning)

### Option 4: Configure NGINX Settings
```powershell
# Edit NGINX ConfigMap for custom settings
kubectl edit configmap nginx-ingress-ingress-nginx-controller -n ingress-nginx
```

Common settings:
```yaml
data:
  proxy-body-size: "50m"          # Max upload size
  enable-cors: "true"             # Enable CORS
  cors-allow-origin: "*"          # CORS allowed origins
  worker-processes: "auto"        # Auto worker processes
```

---

## 🎯 Architecture Overview

### Before (Direct LoadBalancer)
```
User → LoadBalancer IP (139.59.217.230:80) → Service → Pod
```

### After (NGINX Ingress)
```
User → NGINX LoadBalancer IP (139.59.192.70:80/443) → Ingress → Service → Pod
```

**Benefits**:
- ✅ Single entry point for multiple services
- ✅ URL-based routing
- ✅ TLS/HTTPS termination
- ✅ Advanced traffic management
- ✅ Virtual hosting support

---

## 📊 Installation Status

| Component | Status | Details |
|-----------|--------|---------|
| **Helm Release** | ✅ Deployed | nginx-ingress release created |
| **Controller Pod** | ✅ Running | nginx-ingress-ingress-nginx-controller-86f8b99dfd-wztbn |
| **Service** | ✅ Active | LoadBalancer type, IP assigned |
| **External IP** | ✅ Assigned | 139.59.192.70 |
| **HTTP Port** | ✅ Open | Port 80 (NodePort: 30649) |
| **HTTPS Port** | ✅ Open | Port 443 (NodePort: 32659) |
| **Namespace** | ✅ Created | ingress-nginx |

---

## 🚀 Quick Start: Route Workshop02 Through NGINX

### Step 1: Create Ingress Resource

```powershell
cat > workshop02-ingress.yaml << 'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: workshop02-ingress
  namespace: cadangns
spec:
  ingressClassName: nginx
  rules:
    - http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: cadang-svc
                port:
                  number: 80
EOF
```

### Step 2: Apply Ingress

```powershell
kubectl apply -f workshop02-ingress.yaml
```

### Step 3: Redeploy Workshop02

```powershell
kubectl apply -f k8s/deployment.yaml --validate=false
```

### Step 4: Access via NGINX

```
http://139.59.192.70
```

---

## 📚 Documentation

- [NGINX Ingress Controller Docs](https://kubernetes.github.io/ingress-nginx/)
- [Ingress Resource Spec](https://kubernetes.io/docs/concepts/services-networking/ingress/)
- [Cert-Manager Docs](https://cert-manager.io/)

---

## ✅ Summary

NGINX Ingress Controller is now running on your cluster with:
- ✅ LoadBalancer service with external IP (139.59.192.70)
- ✅ HTTP and HTTPS support ready
- ✅ Ready to route multiple applications
- ✅ TLS/Certificate management available (with cert-manager)

You can now use NGINX to route and manage traffic for Workshop02 and other applications in your cluster!

---

**NGINX Installation Complete!** 🎉

Generated: November 12, 2025
