#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if [[ "${1:-}" == "--cleanup" ]]; then
  kubectl delete -f nginx-service.yaml --ignore-not-found
  kubectl delete -f nginx-deployment.yaml --ignore-not-found
  echo "Cleaned up Program 7 resources."
  exit 0
fi

minikube status >/dev/null 2>&1 || minikube start --driver=docker
kubectl apply -f nginx-deployment.yaml
kubectl apply -f nginx-service.yaml
kubectl rollout status deployment/nginx-deployment --timeout=300s
kubectl get deployments,pods,svc -l app=nginx
echo
echo "Service URL:"
minikube service nginx-service --url || true
echo "Cleanup: ./run.sh --cleanup"
