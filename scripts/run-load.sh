#!/bin/bash
set -euo pipefail

echo "Generating Nginx traffic... Press Ctrl+C to stop."
kubectl run load-gen --image=busybox --restart=Never --rm -it -- /bin/sh -c "while true; do wget -qO- http://nginx-server; sleep 2; done"
