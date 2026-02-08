# OpenSearch SRE Lab on Kubernetes

This repository accompanies the blog post "[OpenSearch for SREs: The Open-Source Observability Powerhouse on Kubernetes](https://cloudarch.es/opensearch-sre-lab)" which demonstrates how to set up a production-lite OpenSearch logging stack using Kubernetes, Helm, and automation.

## Features

- OpenSearch Cluster (single-node for demo)
- OpenSearch Dashboards
- Nginx sample application for log generation
- Fluent Bit for log shipping
- Automated Index State Management (ISM) policy for log retention
- Automated OpenSearch Dashboards Index Pattern creation
- All deployed via Helm and Kubernetes Jobs for full GitOps compatibility

## How to Deploy

1.  **Clone this repository:**
    `git clone https://github.com/yourusername/cloudarch.es-opensearch-sre.git`
    `cd cloudarch.es-opensearch-sre`

2.  **Ensure Prerequisites:**
    * Minikube running (`minikube start --cpus 4 --memory 8192 --driver docker`)
    * `kubectl` and `helm` installed.

3.  **Run the Deployment Script:**
    **IMPORTANT:** Before running, open `kubernetes/opensearch-values.yaml`, `kubernetes/fluent-bit-values.yaml`, and `kubernetes/observability-setup-job.yaml` and **replace `YOURPASSWORD` with your actual strong password.**

    `./scripts/deploy-all.sh`

4.  **Generate Load (Optional):**
    `./scripts/generate-load.sh`

5.  **Access Dashboards:**
    `kubectl port-forward svc/my-dashboards-opensearch-dashboards 5601:5601`
    Open `https://localhost:5601` in your browser (admin:YOURPASSWORD).

## Cleanup

`./scripts/cleanup-all.sh`

## Blog Post

Read the full detailed explanation and troubleshooting steps on my blog: [cloudarch.es](https://cloudarch.es/opensearch-sre-lab)
