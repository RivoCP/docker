<div align="center">
  <img src=".github/assets/social-banner.png" alt="RivoCP Docker Banner" width="100%" />

  # RivoCP Docker

  **Official systemd Docker Images, Compose V2 Stack & E2E Test Harness for [RivoCP](https://github.com/RivoCP/rivocp)**

  [![Code Quality & Security](https://github.com/RivoCP/docker/actions/workflows/quality.yml/badge.svg)](https://github.com/RivoCP/docker/actions/workflows/quality.yml)
  [![Publish Image](https://github.com/RivoCP/docker/actions/workflows/release.yml/badge.svg)](https://github.com/RivoCP/docker/actions/workflows/release.yml)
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

# 1. Build base systemd image
bash ./ispc3-docker.sh image debian12

# 2. Build full RivoCP image
bash ./ispc3-docker.sh install debian12 apache --use-php=8.5

# 3. Start container via Docker Compose (Panel: https://127.0.0.1:8080 / :8090)
docker compose up -d
```

## 📚 Related Repositories
- **Core & Panel:** [RivoCP/rivocp](https://github.com/RivoCP/rivocp)
- **Bare-Metal AutoInstaller:** [RivoCP/autoinstaller](https://github.com/RivoCP/autoinstaller)
- **Changelog:** [CHANGELOG.md](CHANGELOG.md)
- **Contributors:** [CONTRIBUTORS.md](CONTRIBUTORS.md)
