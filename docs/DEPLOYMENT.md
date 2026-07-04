# Deployment - kyverno-policy-engine

**Use case:** Policy-as-code with Kyverno

## Infra requirements
→ `terraform/INFRA_REQUIREMENTS.md` - CPU/RAM/storage/network/cost breakdown

## GitOps
Flux watches `main`:
```
flux bootstrap github --owner=you --repository=kyverno-policy-engine
```

## Rollback
```
./scripts/rollback.sh
# or
kubectl rollout undo deploy/kyverno-policy-engine -n kyverno-policy-engine
```
Usually < 30sec.

## Cost
GitHub Free - $0/mo
