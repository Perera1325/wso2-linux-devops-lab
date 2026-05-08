# WSO2 Linux DevOps & SRE Lab

A comprehensive, production-style project designed to simulate real-world infrastructure engineering and Site Reliability Engineering (SRE) workflows using **WSO2 Micro Integrator**, **Linux**, **Docker**, and **Prometheus/Grafana**. 

This project provides an excellent foundation for aspiring DevOps engineers, SREs, and cloud professionals looking to build an impressive portfolio or gain hands-on experience in cloud-native integrations.

## 🎯 Project Goal
To build a real-world Linux troubleshooting and DevOps automation lab using WSO2 Micro Integrator. The lab involves deploying services, simulating failures, implementing monitoring, and automating recovery.

## 🏗️ Architecture
```mermaid
graph TD
    User([User Request]) --> NGINX[NGINX Reverse Proxy]
    NGINX --> WSO2[WSO2 Micro Integrator]
    
    Prometheus[Prometheus Metrics] -.->|Scrapes| WSO2
    Prometheus -.->|Scrapes| NGINX
    Grafana[Grafana Dashboard] -->|Queries| Prometheus

    Scripts[Bash Automation Scripts] -.->|Manages & Recovers| WSO2
    Scripts -.->|Monitors| System[Host System Resources]
```

## 🚀 Key Features & SRE Use Cases
1. **Containerized Deployment:** Uses Docker & Docker Compose to run WSO2, NGINX, and the observability stack.
2. **Automated Recovery:** Bash scripts (`restart-wso2.sh`, `monitor-memory.sh`) to detect high memory usage or failures and recover automatically.
3. **Log Rotation & Maintenance:** Automated shell scripts to prevent disks from filling up (`cleanup-logs.sh`).
4. **Health Checks:** Scripted monitoring of API endpoints (`health-check.sh`).
5. **Full Observability:** Prometheus configuration tailored for WSO2 metrics, visualized via Grafana dashboards.
6. **Failure Simulation:** Includes example logs and scenarios to practice analyzing Java heap dumps, `OutOfMemoryError`s, and Linux system limits.
7. **CI/CD Pipeline:** Uses GitHub Actions to test bash scripts and validate Docker configurations on every push.
8. **Kubernetes-Ready:** Includes a base directory with manifests for future migration to a Kubernetes cluster.

## 🛠️ Technology Stack
- **OS:** Ubuntu Linux (Simulation)
- **Scripting:** Bash
- **Containerization:** Docker & Docker Compose
- **Integration:** WSO2 Micro Integrator, Java, Maven
- **Proxy:** NGINX
- **Observability:** Prometheus, Grafana
- **CI/CD:** GitHub Actions

## 📂 Repository Structure
* `docker/`: Dockerfiles and `docker-compose.yml` for the environment.
* `scripts/`: SRE and DevOps automation scripts.
* `monitoring/`: Prometheus and Grafana configurations.
* `docs/`: Guides on installation and troubleshooting scenarios.
* `logs/`: Example logs for parsing and troubleshooting exercises.
* `kubernetes/`: Kubernetes deployment manifests.
* `.github/workflows/`: CI/CD automation.

## 📚 Getting Started
### Beginner Friendly Instructions
If you are new to Linux or DevOps, this project is designed for you. Start by reading the `docs/installation-guide.md` which will walk you through setting up Docker and running the environment. Then, look at the `scripts/` directory to see how Bash scripting automates the mundane parts of operations.

- **[Installation Guide](docs/installation-guide.md)**
- **[Troubleshooting Scenarios](docs/troubleshooting-scenarios.md)**

## 🔮 Future Improvement Roadmap
- Deploy WSO2 using Helm on a Minikube/Kind Kubernetes cluster.
- Add an ELK (Elasticsearch, Logstash, Kibana) stack for centralized logging.
- Implement Terraform for provisioning infrastructure on AWS.
- Add real alerting via Alertmanager (Slack/Email integrations).

## 🤝 Contributing
Contributions are welcome! Please see the [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on how to submit pull requests or raise issues.

## 📄 License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
