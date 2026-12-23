#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if [[ "${1:-}" == "--cleanup" ]]; then
  docker compose down -v --rmi local 2>/dev/null || true
  echo "Cleaned up Jenkins container, volume & image."
  exit 0
fi

docker compose up -d --build
docker ps --filter "name=mca-jenkins-ci"
echo "Waiting for Jenkins initial admin password..."

for _ in $(seq 1 60); do
  if docker exec mca-jenkins-ci test -s /var/jenkins_home/secrets/initialAdminPassword 2>/dev/null; then
    echo "Jenkins Initial Admin Password:"
    docker exec mca-jenkins-ci cat /var/jenkins_home/secrets/initialAdminPassword
    break
  fi
  sleep 3
done

echo "Open: http://localhost:8080  (cleanup: ./run.sh --cleanup)"
