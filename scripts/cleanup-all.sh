#!/bin/bash
set -euo pipefail

echo "--- Cleaning up OpenSearch SRE Lab ---"

echo "1. Deleting Helm releases..."
helm uninstall my-os || true
helm uninstall my-dashboards || true
helm uninstall fluent-bit || true

echo "2. Deleting Kubernetes Deployments and Services..."
kubectl delete deployment nginx-server || true
kubectl delete svc nginx-server || true

echo "3. Deleting Kubernetes Jobs and ConfigMaps..."
kubectl delete job opensearch-observability-setup || true
kubectl delete cm opensearch-sre-setup-script || true
kubectl delete pod load-gen || true # Clean up the load generator if it's still running

echo "Cleanup complete."
