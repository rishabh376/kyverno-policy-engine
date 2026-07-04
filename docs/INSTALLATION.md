# Installation - kyverno-policy-engine

You'll need: Docker, kubectl, Helm, Go 1.22+

```bash
git clone <repo>
cd kyverno-policy-engine
go test ./...
docker build -t kyverno-policy-engine:local .
```

Infra prerequisites: see `terraform/INFRA_REQUIREMENTS.md`
