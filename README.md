<div align="center">
  <img src=".github/assets/social-banner.png" alt="RivoCP Docker Banner" width="100%" />

  # RivoCP Docker

  **Official Multi-Arch systemd Docker Images, Compose V2 Stack & E2E Test Harness for [RivoCP](https://github.com/RivoCP/rivocp) — `v0.0.1` Beta**

  [![Code Quality & Security](https://github.com/RivoCP/docker/actions/workflows/quality.yml/badge.svg)](https://github.com/RivoCP/docker/actions/workflows/quality.yml)
  [![Security Scanning](https://github.com/RivoCP/docker/actions/workflows/security.yml/badge.svg)](https://github.com/RivoCP/docker/actions/workflows/security.yml)
  [![Publish Image](https://github.com/RivoCP/docker/actions/workflows/release.yml/badge.svg)](https://github.com/RivoCP/docker/actions/workflows/release.yml)
  [![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/RivoCP/docker/badge)](https://scorecard.dev/viewer/?uri=github.com/RivoCP/docker)
  [![GitHub Release](https://img.shields.io/github/v/release/RivoCP/docker?include_prereleases&label=Version&color=brightgreen&logo=github)](https://github.com/RivoCP/docker/releases/latest)
  [![License](https://img.shields.io/badge/License-BSD--3--Clause-blue.svg)](LICENSE)
  [![Support](https://img.shields.io/badge/Support-donate.goover.dev-ff69b4?logo=ko-fi&logoColor=white)](https://donate.goover.dev)
</div>

---

## ✨ Overview

Dedicated Docker systemd environment and Compose V2 stack for running and testing **[RivoCP](https://github.com/RivoCP/rivocp)** together with **[RivoCP AutoInstaller](https://github.com/RivoCP/autoinstaller)**.

## 🚀 Quick Start

```bash
git clone https://github.com/RivoCP/docker.git rivocp-docker
cd rivocp-docker

# 1. Build base systemd image (debian12 | debian13 | ubuntu2204 | ubuntu2404 | ubuntu2604)
bash ./rivocp-docker.sh image debian12

# 2. Build full RivoCP image (apache | nginx | hybrid)
bash ./rivocp-docker.sh install debian12 hybrid --use-php=8.5

# 3. Start container via Docker Compose (Panel: https://127.0.0.1:8080 · Beszel: :8090)
docker compose up -d
```

## 📚 Related Repositories & Documentation
- **Core & Panel:** [RivoCP/rivocp](https://github.com/RivoCP/rivocp)
- **Go Node Agent (`rivocpd`):** [RivoCP/agent](https://github.com/RivoCP/agent)
- **Bare-Metal AutoInstaller:** [RivoCP/autoinstaller](https://github.com/RivoCP/autoinstaller)
- **Extension & Theme Registry:** [RivoCP/registry](https://github.com/RivoCP/registry)
- **Security Policy:** [SECURITY.md](SECURITY.md)
- **Changelog:** [CHANGELOG.md](CHANGELOG.md)
- **Contributors:** [CONTRIBUTORS.md](CONTRIBUTORS.md)
