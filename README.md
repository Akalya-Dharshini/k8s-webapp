 Kubernetes Frontend Web App

A simple frontend web app (HTML, CSS, JS) deployed on Kubernetes using Docker and Minikube.

## Project Features
- Responsive frontend with Bootstrap
- Dockerized for easy deployment
- Kubernetes Deployment with 2 replicas
- NodePort Service to access app in browser

## Folder Structure
app/ # frontend code
Dockerfile # build docker image
nginx.conf # nginx configuration
k8s/ # deployment + service YAML files

powershell
Copy code

## Steps to Run

1. Start Minikube:
```powershell
minikube start
Use Minikube Docker:

powershell
Copy code
& minikube -p minikube docker-env --shell powershell | Invoke-Expression
Build Docker image:

powershell
Copy code
docker build -t k8s-frontend-app .
Deploy to Kubernetes:

powershell
Copy code
kubectl apply -f k8s/deployment.yaml
kubectl get pods -w
Access app:

powershell
Copy code
kubectl port-forward svc/web-service 8080:80
Open http://localhost:8080 in browser.

yaml
Copy code

---

## **How to Push to GitHub**

1. Initialize git (if not done):
```powershell
git init
Add GitHub remote:

powershell
Copy code
git remote add origin https://github.com/Akalya-Dharshini/k8s-webapp.git
Add files and commit:

powershell
Copy code
git add .
git commit -m "Initial commit: Kubernetes frontend web app"
Push to GitHub:

powershell
Copy code
git push -u origin main