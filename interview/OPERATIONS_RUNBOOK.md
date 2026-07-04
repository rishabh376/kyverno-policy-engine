# Operations Runbook - kyverno-policy-engine

Policy-as-code with Kyverno

**On-call? Read this first.**

## Deploy
```
kubectl apply -k k8s/ -n kyverno-policy-engine
kubectl rollout status deploy/kyverno-policy-engine -n kyverno-policy-engine
```

## Rollback (when things go red)
```
./scripts/rollback.sh
# usually < 30sec
```

## Scale up NOW
```
kubectl scale deploy/kyverno-policy-engine --replicas=10 -n kyverno-policy-engine
```

## Logs
```
kubectl logs -l app=kyverno-policy-engine -n kyverno-policy-engine -f --tail=200
```

## Crashloop?
```
kubectl describe pod -l app=kyverno-policy-engine -n kyverno-policy-engine
kubectl logs <pod> --previous -n kyverno-policy-engine
```
90% of the time: missing env var in ConfigMap.

## Metrics
`curl localhost:8080/metrics` or Grafana dashboard in `monitoring/`

## DR / Failover
See `docs/DISASTER_RECOVERY.md` - RTO 15m

We actually tested this. 11 min.
