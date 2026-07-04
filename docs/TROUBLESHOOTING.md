# Troubleshooting - kyverno-policy-engine

**CrashLoopBackOff**  
`kubectl logs deploy/kyverno-policy-engine -n kyverno-policy-engine --previous`  
Usually missing env var. Check the ConfigMap.

**ImagePullBackOff**  
GHCR auth secret expired. `kubectl create secret docker-registry ...`

**500s spiking**  
Check `/metrics`, then Prometheus alerts. Usually downstream timeout.

**Latency p95 high**  
`kubectl get hpa -n kyverno-policy-engine` - is it scaling? Check metrics-server.

**OOMKilled**  
Bump memory limit in `helm/kyverno-policy-engine/values.yaml`. Then find the leak.

**Flux won't sync**  
`flux get kustomizations` - usually git repo URL rotated.
