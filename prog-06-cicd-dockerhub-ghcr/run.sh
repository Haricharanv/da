#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

IMG="mca-prog-06:latest"
NAME="mca-prog-06"
DOCKERHUB_USER="${DOCKERHUB_USER:-hari2code}"
GITHUB_USER_LC="${GITHUB_USER_LC:-haricharanv}"

if [[ "${1:-}" == "--cleanup" ]]; then
  docker rm -f "$NAME" 2>/dev/null || true
  docker rmi -f "$IMG" 2>/dev/null || true
  echo "Cleaned up $NAME"
  exit 0
fi

# Run unit check if node is installed
if command -v node >/dev/null 2>&1; then
  node test.js
fi

docker rm -f "$NAME" 2>/dev/null || true
docker build -t "$IMG" .
docker run -d --name "$NAME" -p 3002:3000 "$IMG"
docker ps --filter "name=$NAME"
echo "Open: http://localhost:3002  |  Health: http://localhost:3002/health"
echo
echo "Optional registry push commands (after docker login):"
echo "  Docker Hub: docker tag $IMG ${DOCKERHUB_USER}/program-6:latest && docker push ${DOCKERHUB_USER}/program-6:latest"
echo "  GHCR:       docker tag $IMG ghcr.io/${GITHUB_USER_LC}/program-6:latest && docker push ghcr.io/${GITHUB_USER_LC}/program-6:latest"
echo "Cleanup: ./run.sh --cleanup"
