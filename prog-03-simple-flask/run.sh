#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

IMG="mca-prog-03:latest"
NAME="mca-prog-03"

if [[ "${1:-}" == "--cleanup" ]]; then
  docker rm -f "$NAME" 2>/dev/null || true
  docker rmi -f "$IMG" 2>/dev/null || true
  echo "Cleaned up $NAME"
  exit 0
fi

docker rm -f "$NAME" 2>/dev/null || true
docker build -t "$IMG" .
docker run -d --name "$NAME" -p 5001:5000 "$IMG"
docker ps --filter "name=$NAME"
echo "Open: http://localhost:5001  (mapped to container :5000; cleanup: ./run.sh --cleanup)"
