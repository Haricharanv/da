# MCA262IA — DevOps Automation Lab Programs (1–10)

Clean, self-contained, one-command repository for all **10 DevOps Automation Lab Programs** — **Hari Charan V (`1RV25MC037`)**, Department of MCA, RV College of Engineering.

---

## Quick Run (Any Program in 1 Command)

```bash
./run.sh            # Interactive menu
./run.sh list       # List all 10 programs
./run.sh 7          # Run Program 7 (Kubernetes Nginx)
./run.sh cleanup 7  # Delete Program 7 resources
```

Or run directly inside any program folder:

```bash
cd prog-02-multistage-node && ./run.sh
cd prog-02-multistage-node && ./run.sh --cleanup
```

---

## Programs Index

All host ports are distinct so multiple Docker programs can run side by side without port conflicts.

| # | Folder | Topic | Stack | Host Access / Port |
| :-: | :--- | :--- | :--- | :--- |
| **1** | `prog-01-docker-flask/` | Flask app in Docker | `python:3.11-slim`, Flask | `http://localhost:5000` |
| **2** | `prog-02-multistage-node/` | Multi-stage Docker build | `node:20-alpine`, Express | `http://localhost:3000` |
| **3** | `prog-03-simple-flask/` | Simple Flask Docker container | `python:3.12-slim`, Flask | `http://localhost:5001` |
| **4** | `prog-04-git-docker-node/` | Git + multi-stage Docker | `node:20` / `20-slim`, Express | `http://localhost:3001` |
| **5** | `prog-05-jenkins-docker/` | Jenkins LTS with Docker CLI | `jenkins/jenkins:lts`, Compose | `http://localhost:8080` |
| **6** | `prog-06-cicd-dockerhub-ghcr/` | Multi-registry CI/CD (Docker Hub & GHCR) | `node:20-alpine`, GitHub Actions | `http://localhost:3002` |
| **7** | `prog-07-k8s-nginx/` | Nginx Deployment & NodePort Service | Kubernetes, Minikube | NodePort `30080` |
| **8** | `prog-08-k8s-configmap-pod/` | Pod with YAML & ConfigMap mount | Kubernetes, `node:20-alpine` | `port-forward 3008:3000` |
| **9** | `prog-09-k8s-namespaces-labels/` | `dev` & `prod` Namespaces + Labels | Kubernetes, `nginx:alpine` | `kubectl get pods -A` |
| **10** | `prog-10-k8s-dashboard-cli/` | Cluster monitoring via CLI & Dashboard | Kubernetes, Minikube Dashboard | `minikube dashboard` |

### Notes
- **Program 6 GitHub Actions:** Its workflow file sits at `prog-06-cicd-dockerhub-ghcr/.github/workflows/docker-publish.yml`. GitHub executes workflows only from a repository's root `.github/workflows/` folder, so copy it there if pushing Program 6 standalone.
- **Credentials & tokens:** Set `GITHUB_USER`, `GITHUB_USER_LC`, or `DOCKERHUB_USER` env vars if needed; never commit PATs, `.env` files, `.pem` keys, or access-key CSVs.
- **Prerequisites:** Docker Engine (Programs 1–6), Docker Compose v2 (Program 5), Minikube + `kubectl` (Programs 7–10).

---

## Push This Repo to Your GitHub (`Haricharanv`)

Your local `gh` token needs re-authentication before pushing:

```bash
gh auth login -h github.com
gh repo create Haricharanv/mca262ia-devops-lab --public --source=. --remote=origin --push
```

Once pushed, you can clone and execute all 10 programs on any lab PC with:

```bash
git clone https://github.com/Haricharanv/mca262ia-devops-lab.git
cd mca262ia-devops-lab && ./run.sh
```
