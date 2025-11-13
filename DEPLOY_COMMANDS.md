# Quick Deployment Commands

## Deploy to Kubernetes (when cluster is accessible)

```powershell
# 1. Deploy everything at once
kubectl apply -f k8s/ --validate=false

# 2. Watch the rollout
kubectl rollout status deployment/cadang-deploy -n cadangns

# 3. Watch pods in real-time
kubectl get pods -n cadangns -w

# 4. Get LoadBalancer IP
kubectl get svc cadang-svc -n cadangns

# 5. Get the external IP directly
kubectl get svc cadang-svc -n cadangns -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
```

## Test the Application

```powershell
# Replace <IP> with your LoadBalancer IP
$LB_IP = kubectl get svc cadang-svc -n cadangns -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
curl http://$LB_IP
```

## Monitor the Deployment

```powershell
# Check pods
kubectl get pods -n cadangns

# Check deployment details
kubectl describe deployment cadang-deploy -n cadangns

# Check pod logs
kubectl logs -n cadangns -l app=workshop02

# Check service
kubectl describe svc cadang-svc -n cadangns
```

## Current Configuration
- **Image**: chukmunnlee/cfdsa-fortune:v1
- **Replicas**: 3
- **Service Port**: 80 → 3000
- **Rolling Update**: maxUnavailable=1, maxSurge=1
- **Guaranteed Availability**: Minimum 2 instances during updates
