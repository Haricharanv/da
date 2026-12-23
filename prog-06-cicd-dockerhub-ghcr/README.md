# Program 6: Multi-Registry Automated Build Pipeline

A lightweight Node.js microservice packaged into minimal container images and automatically published across **Docker Hub** and **GitHub Container Registry (GHCR)** via GitHub Actions.

---

### Container Registry Endpoints

- **Docker Hub:** [`hari2code/program-6:latest`](https://hub.docker.com/r/hari2code/program-6)
- **GitHub Container Registry:** [`ghcr.io/haricharanv/program-6:latest`](https://github.com/users/Haricharanv/packages/container/package/program-6)

---

### Quick Start & Execution

```bash
# 1. Clone repository
git clone https://github.com/Haricharanv/program-6.git
cd program-6

# 2. Build local Docker Image
docker build -t program-6 .

# 3. Run and Test Locally
docker run -d -p 3000:3000 --name p6-service program-6
curl http://localhost:3000
curl http://localhost:3000/health
docker exec p6-service kill 1 && docker rm p6-service

# 4. Push to Docker Hub
docker tag program-6 hari2code/program-6:latest
docker login -u hari2code
docker push hari2code/program-6:latest

# 5. Push to GHCR
docker tag program-6 ghcr.io/haricharanv/program-6:latest
echo "$GITHUB_PAT" | docker login ghcr.io -u Haricharanv --password-stdin
docker push ghcr.io/haricharanv/program-6:latest
```
