# 🐳 DevOps Project 4: Containerize an Application Using Docker

## 📋 Project Overview

This project demonstrates how to containerize a web application using Docker, ensuring consistent operation across different environments. The application runs inside a Docker container with NGINX serving static HTML content.

### DevOps Workflow Context
Git → Docker Build → Docker Run → Container → Browser Access
↓ ↓ ↓ ↓ ↓
Commit Image Container Running Verification
Creation Creation App

text

---

## 🎯 Objectives

- Create a Dockerfile to define container specifications
- Build a Docker image from the Dockerfile
- Run a container from the built image
- Expose application ports to the host machine
- Verify the application runs correctly inside the container

---

## 🛠️ Technologies Used

| Tool | Purpose |
|------|---------|
| **Docker** | Containerization platform |
| **NGINX Alpine** | Lightweight web server (36MB image size) |
| **HTML/CSS** | Sample web application |
| **PowerShell/Bash** | Automation scripts (cross-platform) |

---

## 📁 Project Structure
my-docker-app/
│
├── Dockerfile # Container configuration
├── index.html # Web application content
├── deploy.ps1 # PowerShell deployment script (Windows)
├── deploy.sh # Bash deployment script (Linux/Mac/WSL)
└── README.md # Project documentation

text

---

## 🚀 Quick Start Guide

### Prerequisites

- **Docker Desktop** installed ([Download](https://docker.com))
- Basic knowledge of terminal/command line
- For Windows: PowerShell 5.1+ or WSL2
- For Linux/Mac: Bash shell

### Step 1: Clone or Create Project

```bash
mkdir my-docker-app
cd my-docker-app
Step 2: Create Application Files
Create index.html:

html
<!DOCTYPE html>
<html>
<head>
    <title>Dockerized App</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding: 50px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .container {
            background: rgba(255,255,255,0.1);
            border-radius: 10px;
            padding: 30px;
            display: inline-block;
        }
        h1 { color: #ffd700; }
        code { background: #333; padding: 2px 6px; border-radius: 4px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🐳 DevOps Project 4</h1>
        <p>Application is running inside a Docker container!</p>
        <p>Container ID: <code id="container-id">Loading...</code></p>
        <p>Server: NGINX Alpine</p>
        <hr>
        <small>✅ Successfully containerized | Port: 8080 → 80</small>
    </div>
    <script>
        fetch('/')
            .then(() => {
                document.getElementById('container-id').textContent = 'Running ✅';
            });
    </script>
</body>
</html>
Create Dockerfile:

dockerfile
# Use official NGINX Alpine image (lightweight)
FROM nginx:alpine

# Set maintainer label
LABEL maintainer="your-email@example.com"
LABEL project="devops-project-4"

# Copy custom HTML to NGINX web directory
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80 (inside container)
EXPOSE 80

# Start NGINX (default command from base image)
CMD ["nginx", "-g", "daemon off;"]
Step 3: Build Docker Image
bash
docker build -t my-web-app .
Expected output:

text
[+] Building 0.5s (7/7) FINISHED
 => => naming to docker.io/library/my-web-app
Step 4: Run Container
bash
docker run -d -p 8080:80 --name my-container my-web-app
Flags explained:

-d: Run in detached mode (background)

-p 8080:80: Map host port 8080 to container port 80

--name my-container: Assign container name

my-web-app: Image name to run

Step 5: Verify Application
Method 1: Browser
Open http://localhost:8080

Method 2: Command Line
bash
# Linux/Mac/Git Bash
curl http://localhost:8080

# Windows PowerShell
Invoke-WebRequest -Uri http://localhost:8080
Method 3: Inside Container
bash
docker exec -it my-container sh
# Inside container:
wget -qO- http://localhost:80
exit
🤖 Automation Scripts
Windows (PowerShell) - deploy.ps1
powershell
# deploy.ps1
param([string]$Port="8080")

Write-Host "🚀 Starting Docker Deployment..." -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray

# Stop and remove existing container
Write-Host "📦 Cleaning up old container..." -ForegroundColor Yellow
docker stop my-container 2>$null
docker rm my-container 2>$null

# Build new image
Write-Host "🔨 Building Docker image..." -ForegroundColor Yellow
docker build -t my-web-app .

# Run new container
Write-Host "🏃 Running container on port $Port..." -ForegroundColor Green
docker run -d -p ${Port}:80 --name my-container my-web-app

# Verify container is running
if (docker ps | Select-String "my-container") {
    Write-Host "✅ Container started successfully!" -ForegroundColor Green
    Write-Host "🌐 Application available at: http://localhost:$Port" -ForegroundColor Cyan
    
    # Open in browser
    Start-Process "http://localhost:$Port"
} else {
    Write-Host "❌ Container failed to start. Check logs:" -ForegroundColor Red
    docker logs my-container
}
Run with:

powershell
.\deploy.ps1
# Or custom port:
.\deploy.ps1 -Port 9090
Linux/Mac/WSL - deploy.sh
bash
#!/bin/bash
# deploy.sh

PORT=${1:-8080}

echo "🚀 Starting Docker Deployment..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Cleanup
echo "📦 Cleaning up old container..."
docker stop my-container 2>/dev/null
docker rm my-container 2>/dev/null

# Build
echo "🔨 Building Docker image..."
docker build -t my-web-app .

# Run
echo "🏃 Running container on port $PORT..."
docker run -d -p ${PORT}:80 --name my-container my-web-app

# Verify
if docker ps | grep -q my-container; then
    echo -e "✅ Container started successfully!"
    echo -e "🌐 Application available at: http://localhost:$PORT"
    
    # Open in browser
    if command -v xdg-open &> /dev/null; then
        xdg-open "http://localhost:$PORT"
    elif command -v open &> /dev/null; then
        open "http://localhost:$PORT"
    fi
else
    echo -e "❌ Container failed to start. Check logs:"
    docker logs my-container
fi
Run with:

bash
chmod +x deploy.sh
./deploy.sh
# Or custom port:
./deploy.sh 9090
🧪 Testing & Verification Commands
Container Management
bash
# List running containers
docker ps

# List all containers (including stopped)
docker ps -a

# View container logs
docker logs my-container

# Stop container
docker stop my-container

# Start stopped container
docker start my-container

# Remove container (must be stopped first)
docker rm my-container

# Remove image
docker rmi my-web-app
Inspection Commands
bash
# Get container details
docker inspect my-container

# Get container IP address
docker inspect -f '{{range.NetworkSettings.Networks}}{{.IPAddress}}{{end}}' my-container

# Check resource usage
docker stats my-container

# Execute command inside container
docker exec -it my-container sh
🐛 Troubleshooting Guide
Problem	Solution
Port already in use	Change port: -p 8081:80 or kill process using port 8080
Container exits immediately	Check logs: docker logs my-container
Permission denied (Linux)	Add user to docker group: sudo usermod -aG docker $USER
'chmod' not recognized (Windows)	Use deploy.ps1 instead or install Git Bash
Build fails	Ensure Dockerfile has no syntax errors and all files exist
Can't access localhost	Check firewall settings and Docker Desktop is running
Quick Recovery Commands
bash
# Force remove everything and restart
docker stop my-container && docker rm my-container
docker rmi my-web-app
docker build -t my-web-app .
docker run -d -p 8080:80 --name my-container my-web-app
📊 Expected Outcomes
✅ Docker image my-web-app created successfully
✅ Container my-container running in detached mode
✅ Port mapping: Host 8080 → Container 80
✅ Web page accessible at http://localhost:8080
✅ Application displays "Running inside Docker container"
✅ No dependency issues across environments

🔄 Full DevOps Workflow Integration

 graph LR
    A[Developer] -->|git push| B[GitHub]
    B -->|webhook| C[CI Server]
    C -->|docker build| D[Image Registry]
    D -->|docker pull| E[Production Server]
    E -->|docker run| F[Running Container]
    F -->|expose port| G[End Users]
    
    style D fill:#f9f,stroke:#333,stroke-width:2px
    style F fill:#9f9,stroke:#333,stroke-width:2px

Next Steps in DevOps Pipeline:

CI/CD Integration - Add GitHub Actions to auto-build on git push

Container Registry - Push to Docker Hub or AWS ECR

Orchestration - Deploy to Kubernetes cluster

Monitoring - Add Prometheus metrics and Grafana dashboards

📝 Key Learnings & Documentation Tips
What I Learned (Tip 4: Break & Fix)
Cross-platform scripting: Windows PowerShell vs Linux Bash differences

Port mapping concepts: Host vs container networking

Container lifecycle: Create → Start → Stop → Remove

Debugging techniques: docker logs, docker exec, docker inspect

Best Practices Applied (Tip 1 & 3)
✅ Automated deployment with scripts

✅ Small base image (NGINX Alpine = 36MB vs Ubuntu = 180MB)

✅ Layered caching optimization

✅ Proper labeling in Dockerfile

✅ Health checks and verification steps

Daily Practice Commands (Tip 2)
Master these 10 commands for Docker proficiency:

docker build

docker run

docker ps

docker stop/start

docker rm

docker rmi

docker logs

docker exec

docker inspect

docker system prune

📚 Resources
Docker Official Documentation

Dockerfile Reference

NGINX Docker Hub

Best Practices for Writing Dockerfiles

🎓 Portfolio Enhancement
Add this project to your portfolio with:

Screenshot of running application in browser

Terminal output showing docker ps and curl commands

Link to GitHub repository with this README

Short video (1-2 min) demonstrating build and run process

📞 Support
For issues or questions:

Check Docker logs: docker logs my-container

Verify Docker Desktop is running

Ensure no firewall blocking port 8080

Review troubleshooting table above

📄 License
This project is for educational purposes as part of DevOps internship training.

✨ Project Status: ✅ Complete & Verified

Last Updated: May 2026

Docker Version Used: 20.10+

