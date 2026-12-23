# da — MCA262IA DevOps Automation Lab Programs (1–10)

Short, easy-to-clone repository for all **10 DevOps Automation Lab Programs** — **Hari Charan V (`1RV25MC037`)**, Department of MCA, RV College of Engineering.

---

## Clone & Run (Lab PC)

```bash
git clone https://github.com/Haricharanv/da.git
cd da
./run.sh             # Interactive menu (1–10, or 'c <n>' to clean up)
./run.sh 7           # Run Program 7 directly
./run.sh cleanup 7   # Clean up Program 7 resources
```

Or run directly inside any program folder:

```bash
cd p7 && ./run.sh
cd p7 && ./run.sh --cleanup
```

---

## Programs Index

All host ports are distinct so multiple Docker programs can run side by side without conflicts.

| # | Folder | Topic | Stack | Host Access / Port |
| :-: | :--- | :--- | :--- | :--- |
| **1** | `p1/` | Flask app in Docker | `python:3.11-slim`, Flask | `http://localhost:5000` |
| **2** | `p2/` | Multi-stage Docker build | `node:20-alpine`, Express | `http://localhost:3000` |
| **3** | `p3/` | Simple Flask Docker container | `python:3.12-slim`, Flask | `http://localhost:5001` |
| **4** | `p4/` | Git + multi-stage Docker | `node:20` / `20-slim`, Express | `http://localhost:3001` |
| **5** | `p5/` | Jenkins LTS with Docker CLI | `jenkins/jenkins:lts`, Compose | `http://localhost:8080` |
| **6** | `p6/` | Multi-registry CI/CD (Docker Hub & GHCR) | `node:20-alpine`, GitHub Actions | `http://localhost:3002` |
| **7** | `p7/` | Nginx Deployment & NodePort Service | Kubernetes, Minikube | NodePort `30080` |
| **8** | `p8/` | Pod with YAML & ConfigMap mount | Kubernetes, `node:20-alpine` | `port-forward 3008:3000` |
| **9** | `p9/` | `dev` & `prod` Namespaces + Labels | Kubernetes, `nginx:alpine` | `kubectl get pods -A` |
| **10** | `p10/` | Cluster monitoring via CLI & Dashboard | Kubernetes, Minikube Dashboard | `minikube dashboard` |

### Notes
- **Program 6 GitHub Actions:** Its workflow file sits at `p6/.github/workflows/docker-publish.yml`. GitHub executes workflows only from a repository's root `.github/workflows/` folder, so copy it there if pushing `p6` standalone.
- **Credentials & tokens:** Set `GITHUB_USER`, `GITHUB_USER_LC`, or `DOCKERHUB_USER` env vars if needed; never commit PATs, `.env` files, `.pem` keys, or access-key CSVs.
- **Prerequisites:** Docker Engine (`p1`–`p6`), Docker Compose v2 (`p5`), Minikube + `kubectl` (`p7`–`p10`).
