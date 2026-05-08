# Installation Guide

Welcome to the WSO2 Linux DevOps & SRE Lab! This guide will help you install the necessary tools, clone this repository, and start the local environment.

## Prerequisites

To run this lab locally, you will need a Linux environment (Ubuntu 20.04+ is recommended, but other modern distros will work) and the following dependencies installed:

1. **Docker**
2. **Docker Compose**
3. **Git**
4. **Curl** & **Bash** (These usually come pre-installed on Linux)

### Step 1: Install Dependencies (Ubuntu)

```bash
# Update package index
sudo apt update

# Install Git and Curl
sudo apt install -y git curl

# Install Docker
sudo apt install -y docker.io

# Enable and start Docker
sudo systemctl enable docker
sudo systemctl start docker

# Add your user to the docker group so you don't need 'sudo' for docker commands
sudo usermod -aG docker $USER
newgrp docker

# Install Docker Compose (v2 plugin)
sudo apt install -y docker-compose-plugin
```

### Step 2: Clone the Repository

```bash
git clone https://github.com/Perera1325/wso2-linux-devops-lab.git
cd wso2-linux-devops-lab
```

### Step 3: Start the Environment

Navigate to the root directory of the project and run:

```bash
cd docker
docker compose up -d
```

This will pull the required images and start the following services:
- **WSO2 Micro Integrator** (Backend Integration Engine)
- **NGINX** (Reverse Proxy)
- **Prometheus** (Metrics Scraper)
- **Grafana** (Visualization Dashboard)

### Step 4: Verify the Setup

1. **Check if all containers are running:**
   ```bash
   docker compose ps
   ```
   All services should show a status of "Up".

2. **Access the Endpoints:**
   - **WSO2 MI Management API:** `http://localhost:9164/management/`
   - **Prometheus:** `http://localhost:9090`
   - **Grafana:** `http://localhost:3000` (Default login: `admin` / `admin`)

3. **Check the WSO2 Health:**
   You can use the health check script provided in this lab:
   ```bash
   cd ../scripts
   ./health-check.sh
   ```

## Next Steps

Now that the lab is up and running, proceed to the [Troubleshooting Scenarios](troubleshooting-scenarios.md) to practice handling failures, or examine the Bash automation in the `scripts/` folder.
