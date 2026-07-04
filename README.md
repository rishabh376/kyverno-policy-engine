# kyverno-policy-engine

> Policy-as-code with Kyverno

**Domain:** devsecops | **Complexity:** expert | **Stack:** Go, Kyverno, Vault, Falco, Sigstore, In-Toto, SLSA L3

| | |
|---|---|
| Use case | Policy-as-code with Kyverno |
| Pain point | No resource limits = noisy neighbor OOMs weekly |
| Success metric | Enforce limits, registry allowlist, netpol |
| Cost | $0/mo on GitHub Free |

## Why this exists

No resource limits = noisy neighbor OOMs weekly. Policy-as-code with Kyverno

## Quick start

```bash
docker build -t kyverno-policy-engine:local .
docker run -p 8080:8080 kyverno-policy-engine:local
curl http://localhost:8080/healthz
```

## Architecture

```
GitHub CI -> GHCR -> K8s -> Prometheus -> Grafana
     ^                         |
   FluxCD <--------------------+
```

See `docs/ARCHITECTURE.md`

## Infrastructure

Full spec: `terraform/INFRA_REQUIREMENTS.md`

TL;DR: K8s cluster, 2-10 pods HPA, $0 on GitHub Free

## Docs

- `docs/ARCHITECTURE.md` - components, tradeoffs
- `docs/DESIGN_DISCUSSION.md` - how we decided to build this
- `docs/DEPLOYMENT.md` - GitOps, rollback
- `docs/SECURITY.md` - threat model
- `docs/TROUBLESHOOTING.md` - 3am runbook
- `terraform/INFRA_REQUIREMENTS.md` - **infra: CPU/RAM/storage/cost**

Interview prep: `interview/`
