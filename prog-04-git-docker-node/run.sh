#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

IMG="mca-prog-04:latest"
NAME="mca-prog-04"
GITHUB_USER="${GITHUB_USER:-Haricharanv}"

if [[ "${1:-}" == "--cleanup" ]]; then
  docker rm -f "$NAME" 2>/dev/null || true
  docker rmi -f "$IMG" 2>/dev/null || true
  echo "Cleaned up $NAME"
  exit 0
fi

docker rm -f "$NAME" 2>/dev/null || true
docker build -t "$IMG" .
docker run -d --name "$NAME" -p 3001:3000 "$IMG"
docker ps --filter "name=$NAME"
echo "Open: http://localhost:3001  (mapped to container :3000; cleanup: ./run.sh --cleanup)"
echo
echo "To push as a standalone Git repo:"
echo "  git init && git add . && git commit -m 'Initial commit' && git branch -M main"
echo "  git remote add origin https://github.com/${GITHUB_USER}/program-4.git"
echo "  git push -u origin main"
