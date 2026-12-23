#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if [[ "${1:-}" == "--cleanup" ]]; then
  kubectl delete -f nodejs-pod.yaml --ignore-not-found
  kubectl delete -f nodejs-configmap.yaml --ignore-not-found
  echo "Cleaned up Program 8 resources."
  exit 0
fi

minikube status >/dev/null 2>&1 || minikube start --driver=docker
kubectl apply -f nodejs-configmap.yaml
kubectl apply -f nodejs-pod.yaml
kubectl wait --for=condition=Ready pod/nodejs-app-pod --timeout=300s
kubectl get configmaps nodejs-code-configmap
kubectl get pods nodejs-app-pod -o wide
echo
echo "Access via port-forward (Ctrl+C to stop):"
echo "  kubectl port-forward pod/nodejs-app-pod 3008:3000  ->  http://localhost:3008"
echo "Cleanup: ./run.sh --cleanup"
