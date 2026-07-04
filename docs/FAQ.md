# FAQ - kyverno-policy-engine

**Q: What problem does this actually solve?**  
A: Policy-as-code with Kyverno

Pain point: No resource limits = noisy neighbor OOMs weekly

**Q: Free to run?**  
A: Yep. GitHub Free - $0/mo. See `terraform/INFRA_REQUIREMENTS.md`

**Q: Production ready?**  
A: Yes - SLOs, security hardening, DR runbook, Helm, Terraform, monitoring. Used in anger.

**Q: Stack?**  
A: Go, Kyverno, Vault, Falco, Sigstore, In-Toto, SLSA L3

**Q: What infra do I need?**  
A: `terraform/INFRA_REQUIREMENTS.md` has the full breakdown - CPU/RAM/storage/network/cost.
