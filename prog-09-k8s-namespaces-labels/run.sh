#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if [[ "${1:-}" == "--cleanup" ]]; then
  kubectl delete -f pods.yaml --ignore-not-found
  kubectl delete -f namespaces.yaml --ignore-not-found
  echo "Cleaned up Program 9 namespaces & pods."
  exit 0
fi

minikube status >/dev/null 2>&1 || minikube start --driver=docker
kubectl apply -f namespaces.yaml
kubectl apply -f pods.yaml
kubectl wait --for=condition=Ready pod/frontend-pod pod/backend-pod -n dev --timeout=300s
kubectl wait --for=condition=Ready pod/frontend-pod pod/backend-pod -n prod --timeout=300s

echo "=== Namespaces ===" && kubectl get namespaces dev prod
echo "=== dev Pods ==="   && kubectl get pods -n dev --show-labels
echo "=== prod Pods ==="  && kubectl get pods -n prod --show-labels
echo "=== Filter: app=frontend across all namespaces ==="
kubectl get pods -A -l app=frontend --show-labels
echo "Cleanup: ./run.sh --cleanup"
