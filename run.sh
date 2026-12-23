#!/usr/bin/env bash
# Interactive launcher for all 10 MCA262IA DevOps Automation Lab Programs.
# Usage:
#   ./run.sh            -> interactive menu
#   ./run.sh list       -> list all programs
#   ./run.sh <1-10>     -> run a specific program
#   ./run.sh cleanup <1-10> -> clean up a specific program
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

declare -A PROGS=(
  [1]="p1|Flask app in python:3.11-slim (http://localhost:5000)"
  [2]="p2|Multi-stage Express.js in node:20-alpine (http://localhost:3000)"
  [3]="p3|Simple Flask app in python:3.12-slim (http://localhost:5001)"
  [4]="p4|Git + multi-stage Express.js (http://localhost:3001)"
  [5]="p5|Jenkins LTS + Docker CLI via Compose (http://localhost:8080)"
  [6]="p6|CI/CD Node microservice for Docker Hub & GHCR (http://localhost:3002)"
  [7]="p7|Kubernetes Nginx Deployment + NodePort 30080"
  [8]="p8|Kubernetes Pod + ConfigMap (Node.js :3000 -> pf :3008)"
  [9]="p9|Kubernetes dev & prod Namespaces + labeled Pods"
  [10]="p10|Kubernetes CLI monitoring & Dashboard Web UI"
)

list_progs() {
  echo "MCA262IA — DevOps Automation Lab Programs (1RV25MC037)"
  echo "------------------------------------------------------"
  for i in $(seq 1 10); do
    IFS='|' read -r dir desc <<< "${PROGS[$i]}"
    printf "  %2d) %-5s %s\n" "$i" "$dir" "$desc"
  done
}

run_prog() {
  local num="$1"
  local flag="${2:-}"
  if [[ -z "${PROGS[$num]:-}" ]]; then
    echo "Invalid program number: $num (expected 1-10)" >&2
    exit 1
  fi
  IFS='|' read -r dir desc <<< "${PROGS[$num]}"
  echo "==> Program $num: $desc"
  exec "$ROOT/$dir/run.sh" ${flag:+$flag}
}

case "${1:-}" in
  list|-l|--list)
    list_progs
    ;;
  cleanup|clean)
    if [[ -z "${2:-}" ]]; then
      echo "Usage: $0 cleanup <1-10>" >&2
      exit 1
    fi
    run_prog "$2" --cleanup
    ;;
  [1-9]|10)
    run_prog "$1"
    ;;
  "")
    list_progs
    echo
    read -rp "Enter program number (1-10), or 'c <n>' to clean up: " ans
    if [[ "$ans" =~ ^[cC][[:space:]]+([1-9]|10)$ ]]; then
      run_prog "${BASH_REMATCH[1]}" --cleanup
    elif [[ "$ans" =~ ^([1-9]|10)$ ]]; then
      run_prog "$ans"
    else
      echo "Aborted: '$ans' is not a valid choice." >&2
      exit 1
    fi
    ;;
  *)
    echo "Usage: $0 [list | <1-10> | cleanup <1-10>]" >&2
    exit 1
    ;;
esac
