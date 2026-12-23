#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if [[ "${1:-}" == "--cleanup" ]]; then
  kubectl delete -f service.yaml --ignore-not-found
  kubectl delete -f deployment.yaml --ignore-not-found
  echo "Cleaned up Program 10 resources."
  exit 0
fi

minikube status >/dev/null 2>&1 || minikube start --driver=docker --cpus=2 --memory=4096
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl rollout status deployment/nginx-dashboard-demo --timeout=300s

echo "=== Nodes ==="       && kubectl get nodes
echo "=== Deployments ===" && kubectl get deployments nginx-dashboard-demo
echo "=== Pods ==="        && kubectl get pods -l app=nginx-demo -o wide
echo "=== Service ==="     && kubectl get svc nginx-dashboard-svc
echo "=== Logs (all pods) ===" && kubectl logs -l app=nginx-demo --tail=10 || true
echo
echo "Open Web App:      minikube service nginx-dashboard-svc"
echo "Open K8s Dashboard: minikube dashboard"
echo "Cleanup:           ./run.sh --cleanup"
