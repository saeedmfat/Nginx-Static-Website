# 🚀 Nginx Static Website in Docker

[![Docker](https://img.shields.io/badge/Docker-2CA5E0?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com)
[![Nginx](https://img.shields.io/badge/NGINX-269539?style=for-the-badge&logo=nginx&logoColor=white)](https://nginx.org)
[![GitHub Stars](https://img.shields.io/github/stars/saeedmfat/Nginx-Static-Website?style=for-the-badge)](https://github.com/saeedmfat/Nginx-Static-Website/stargazers)
[![Last Commit](https://img.shields.io/github/last-commit/saeedmfat/Nginx-Static-Website?style=for-the-badge)](https://github.com/saeedmfat/Nginx-Static-Website/commits/main)

## ✨ Features

| Feature          | Description                          |
|------------------|--------------------------------------|
| 🔒 Security      | CSP, XSS Protection, secure headers |
| 🚀 Performance   | Gzip compression, browser caching   |
| 📦 Containerized | Docker + Docker Compose setup        |
| 🩺 Healthchecks  | Automated container monitoring      |
| ⚡ Optimization  | CPU/Memory limits, auto-restart     |

## 🛠️ Quick Start

```bash
# Clone & Run
git clone https://github.com/saeedmfat/Nginx-Static-Website.git
cd Nginx-Static-Website
docker-compose up -d --build
```

Access: http://localhost:8080

## 🏗️ Architecture

```mermaid
graph TD
    A[Docker Host] --> B[Nginx Container]
    B --> C[Static Files]
    B --> D[Logs]
    B --> E[Network]
```

## 📂 Directory Structure

```
Nginx-Static-Website/
├── docker-compose.yml    # Container orchestration
├── Dockerfile           # Image build instructions
├── nginx/               # Nginx configs
│   ├── conf.d/          # Server blocks
│   └── nginx.conf       # Main config
└── static/              # Website content
    ├── css/             # Stylesheets
    ├── images/          # Media assets
    └── index.html       # Main page
```

## 🌐 Production Guide

1. **Domain Setup**:
   ```nginx
   server_name yourdomain.com www.yourdomain.com;
   ```
2. **HTTPS**:
   ```bash
   # Using Let's Encrypt
   certbot --nginx -d yourdomain.com
   ```
3. **Monitoring**:
   ```bash
   docker stats static-website
   ```

[![GitHub Issues](https://img.shields.io/github/issues/saeedmfat/Nginx-Static-Website?style=flat-square)](https://github.com/saeedmfat/Nginx-Static-Website/issues)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen?style=flat-square)](https://github.com/saeedmfat/Nginx-Static-Website/pulls)
