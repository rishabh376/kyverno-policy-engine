#!/usr/bin/env bash
set -euo pipefail
kubectl rollout undo deploy/kyverno-policy-engine
