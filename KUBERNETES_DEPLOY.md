# Kubernetes Deployment Instructions for workshop02

## Prerequisites
- Kubernetes cluster must be accessible
- kubectl configured and connected to your cluster
- Docker image `chukmunnlee/cfdsa-fortune:v1` available on Docker Hub

## Issue Encountered
The cluster is currently experiencing connectivity issues:
- Cloudflare Gateway errors
- TLS certificate verification issues
- Connection to DigitalOcean cluster blocked

## Workaround Applied
```powershell
kubectl config set-cluster do-sgp1-k8s-1-33-1-do-5-sgp1-1762824923309 --insecure-skip-tls-verify=true
```

## Current Configuration
- **Application Image**: `chukmunnlee/cfdsa-fortune:v1`
- **Replicas**: 3
- **Rolling Update Strategy**: Ensures 2 instances always available during updates
  - `maxUnavailable: 1` (only 1 pod can be down at a time)
  - `maxSurge: 1` (can create 1 extra pod during rollout)

## Deployment Steps

### 1. Create Namespace
```powershell
kubectl apply -f k8s/namespace.yaml --validate=false
```

### 2. Deploy Application (3 replicas with rolling update)
```powershell
kubectl apply -f k8s/deployment.yaml --validate=false
```

### 3. Create LoadBalancer Service
```powershell
kubectl apply -f k8s/service.yaml --validate=false
```

### 4. Monitor the Rolling Update
```powershell
# Watch rollout status
kubectl rollout status deployment/cadang-deploy -n cadangns

# Watch pods update in real-time
kubectl get pods -n cadangns -w
```

### 5. Verify Deployment
```powershell
# Check namespace
kubectl get namespace cadangns

# Check pods (should show 3 running pods)
kubectl get pods -n cadangns

# Check deployment
kubectl get deployment cadang-deploy -n cadangns

# Check service and get LoadBalancer IP
kubectl get svc cadang-svc -n cadangns
```

### 6. Access Application
Once the LoadBalancer service is provisioned, get the external IP:
```powershell
kubectl get svc cadang-svc -n cadangns -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
```

Access your application at: `http://<EXTERNAL-IP>`

The cfdsa-fortune application will display random fortune cookie messages.

## Alternative: Deploy All at Once
```powershell
kubectl apply -f k8s/ --validate=false
```

## Updating the Application

The deployment is configured with a RollingUpdate strategy that ensures at least 2 instances are always available during updates.

### To update to a new image version:
```powershell
# Method 1: Update the deployment.yaml file and apply
kubectl apply -f k8s/deployment.yaml --validate=false

# Method 2: Use kubectl set image
kubectl set image deployment/cadang-deploy workshop02=chukmunnlee/cfdsa-fortune:v2 -n cadangns

# Monitor the rollout
kubectl rollout status deployment/cadang-deploy -n cadangns

# Check rollout history
kubectl rollout history deployment/cadang-deploy -n cadangns
```

### Rollback if needed:
```powershell
# Rollback to previous version
kubectl rollout undo deployment/cadang-deploy -n cadangns

# Rollback to specific revision
kubectl rollout undo deployment/cadang-deploy --to-revision=1 -n cadangns
```

## Troubleshooting

### If cluster connection fails:
1. Check if Cloudflare WARP or VPN is blocking access
2. Temporarily disable firewall/security software
3. Verify kubeconfig is correct: `kubectl config view`
4. Test cluster connectivity: `kubectl cluster-info`

### If LoadBalancer stays in Pending:
```powershell
kubectl describe svc cadang-svc -n cadangns
```

### Check pod logs:
```powershell
kubectl logs -n cadangns -l app=workshop02
```

### Check pod status:
```powershell
kubectl describe pods -n cadangns
```

## Clean Up
To remove all resources:
```powershell
kubectl delete namespace cadangns
```

Or individually:
```powershell
kubectl delete -f k8s/service.yaml
kubectl delete -f k8s/deployment.yaml
kubectl delete -f k8s/namespace.yaml
```

## Manifest Files Created

All Kubernetes manifests are in the `k8s/` directory:
- `namespace.yaml` - Creates cadangns namespace
- `deployment.yaml` - Creates 3-replica deployment named cadang-deploy with rolling update strategy
  - Image: `chukmunnlee/cfdsa-fortune:v1`
  - Strategy: RollingUpdate with maxUnavailable=1, maxSurge=1
  - Ensures 2 instances always available during updates
- `service.yaml` - Creates LoadBalancer service named cadang-svc on port 80 → 3000

## Testing the Application

Once deployed and accessible via LoadBalancer IP:

```powershell
# Test the application
curl http://<EXTERNAL-IP>

# Or open in browser
Start-Process "http://<EXTERNAL-IP>"

# Test multiple times to see load balancing across replicas
1..10 | ForEach-Object { curl http://<EXTERNAL-IP>; Start-Sleep -Seconds 1 }
```
