#!/bin/bash
set -euo pipefail

echo "--- Deploying OpenSearch SRE Lab ---"

echo "1. Adding Helm repositories..."
helm repo add opensearch https://opensearch-project.github.io/helm-charts/
helm repo add fluent https://fluent.github.io/helm-charts
helm repo update

echo "2. Deploying OpenSearch Cluster and Dashboards..."
helm install my-os opensearch/opensearch -f kubernetes/opensearch-values.yaml
helm install my-dashboards opensearch/opensearch-dashboards

echo "Waiting for OpenSearch pods to be ready (this may take a few minutes)..."
kubectl wait --for=condition=ready pod -l app.kubernetes.io/name=opensearch --timeout=300s

echo "3. Deploying Nginx Sample Application..."
kubectl create deployment nginx-server --image=nginx
kubectl expose deployment nginx-server --port=80

echo "4. Deploying Fluent Bit Log Shipper..."
helm install fluent-bit fluent/fluent-bit -f kubernetes/fluent-bit-values.yaml

echo "Waiting for Fluent Bit pods to be ready..."
kubectl wait --for=condition=ready pod -l app.kubernetes.io/name=fluent-bit --timeout=120s

echo "5. Running Observability Setup Job (ISM Policy & Index Pattern)..."
kubectl apply -f kubernetes/observability-setup-job.yaml

echo "Deployment complete! Check 'kubectl get pods' for status."
echo "To generate load: ./scripts/generate-load.sh"
echo "To access Dashboards: kubectl port-forward svc/my-dashboards-opensearch-dashboards 5601:5601"
