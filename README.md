# Automated System Health Check & DevSecOps Security Pipeline

A hands-on DevOps & DevSecOps project featuring automated Linux health monitoring and CI/CD container vulnerability scanning.

## Features
- **Bash Automation (`health_check.sh`):** Monitors disk usage and triggers automated alerts when utilization exceeds 80%.
- **Containerization (`Dockerfile`):** Packages the health check script into a lightweight `nginx:alpine` Docker image.
- **DevSecOps CI/CD (GitHub Actions + Trivy):** Automatically builds the Docker image and scans for `CRITICAL` and `HIGH` vulnerabilities on every push to `main`.

## Run Locally
```bash
chmod +x health_check.sh
./health_check.sh
