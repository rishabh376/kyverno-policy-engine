# Setup - kyverno-policy-engine

Policy-as-code with Kyverno

1. **Infra first**: `cd terraform && terraform init && terraform apply`
   Full spec in `terraform/INFRA_REQUIREMENTS.md`
2. `kubectl apply -k k8s/ -n kyverno-policy-engine`
3. `kubectl port-forward svc/kyverno-policy-engine 8080:80 -n kyverno-policy-engine`
4. `curl localhost:8080/healthz`

Env vars: `PORT=8080`, `LOG_LEVEL=info`
