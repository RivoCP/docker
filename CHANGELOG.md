# Changelog

All notable changes to **RivoCP Docker** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased]

### Fixed
- **Removed Remaining Legacy `ispconfig` Filenames (`rivocp-docker.sh`):** Updated database backup cleanup glob (`rivocp_db_backup_*.sql`) and PHP-FPM systemd drop-in filename (`rivocp.conf`) to RivoCP naming.

## [1.0.0] - 2027-01-02

### Changed
- **Debian 13 (Trixie) Default Base Image & Hardening (`Dockerfile`, `compose.yaml`, `rivocp-docker.sh`):** Switched default `BASE_IMAGE` from `debian:12` to `debian:13` with `apt-get upgrade -y --no-install-recommends`, added `gnupg`, `lsb-release`, `apt-transport-https`, `jq`, and `sudo` for PHP 8.6 (Sury), CrowdSec, Caddy, and `rivocp-update`, and added systemd container drop-ins (`PrivateUsers=false`) for `crowdsec.service` alongside `redis-server.service`.
- **Caddy Webserver, HTTP/3 QUIC & CrowdSec Fleet Agent Support (`rivocp-docker.sh`, `compose.yaml`, `post-install.sh`, `README.md`):** Added `caddy` (`--use-caddy`) to `rivocp-docker.sh` (`install`/`system`/`write_ini`), made `RIVOCP_CHANNEL` configurable (default `stable`), exposed `443/udp` (HTTP/3 QUIC) and `8095/tcp` (`crowdsec-node-agent`) in `compose.yaml`, made `rar` optional in `post-install.sh`, and ensured `/var/log/rivocp/auth.log` + `filament:assets` readiness.
- **CI & Security Alignment (`quality.yml`, `security.yml`):** Upgraded PHP lint stage to PHP 8.6 and enabled `ignore-unfixed: true` on `aquasecurity/trivy-action`.

## [0.0.3] - 2026-12-11

### Changed
- **Licensing (`LICENSE`, `README.md`):** Switched `RivoCP/docker` to **GNU Affero General Public License v3.0 or later (`AGPL-3.0-or-later`)** under `RivoCP Project`.

### Fixed
- **ShellCheck CI Cleanliness (`rivocp-docker.sh`):** Removed unused local variable `ver` (`SC2034`) and annotated intentional `EXIT` trap expansion (`SC2064`).

## [0.0.1] - 2026-12-08

> **First Public Beta (`0.x.x` development series)** — Official Multi-Arch (`amd64`/`arm64`) systemd Docker base images & Compose V2 stack for RivoCP.

### Added
- **Multi-Arch GHCR Builds (`release.yml`):** Added `docker/setup-qemu-action@v3` and `platforms: linux/amd64,linux/arm64` so `ghcr.io/rivocp/rivocp-base` publishes native x86_64 and ARM64 images with SLSA build provenance.
- **Hybrid Webserver & Ubuntu 22.04–26.04 Support (`rivocp-docker.sh`):** Added `hybrid` webserver mode (`--use-hybrid`), `ubuntu2204`/`ubuntu2404`/`ubuntu2604` base images, and standalone GitHub fallback for `RivoCP/autoinstaller` (no monorepo required).

### Security
- **Hardened `Dockerfile`:** Pinned `debian:12` base image by SHA-256 digest and added native `systemd` `HEALTHCHECK`.
- Added [`SECURITY.md`](SECURITY.md), [`.github/CODEOWNERS`](.github/CODEOWNERS), [`.github/dependabot.yml`](.github/dependabot.yml), and dedicated [`.github/workflows/security.yml`](.github/workflows/security.yml) (CodeQL `actions`, Trivy IaC/vuln/secret SARIF scan, OpenSSF Scorecard) with `step-security/harden-runner@v2`, least-privilege permissions, and SLSA build provenance attestations (`actions/attest-build-provenance@v4`) in `release.yml`.
- Upgraded branding assets ([`.github/assets/logo.png`](.github/assets/logo.png), [`.github/assets/logo.svg`](.github/assets/logo.svg), [`.github/assets/social-banner.png`](.github/assets/social-banner.png)) to the new RivoCP flowing-R multi-server cluster identity (< 1 MB).

### Changed
- **Full Runtime Cutover to 100% RivoCP Paths & Keys:** Updated `rivocp-auto.ini`, `rivocp-docker.sh`, and `post-install.sh` to `/usr/local/rivocp`, `/var/log/rivocp`, `/root/rivocp_src`, `rivoserver.*`, and `mysql_rivocp_user=rivocp`.
- **Default Database Renamed to `dbrivocp`:** Updated `rivocp-auto.ini`, `post-install.sh`, and `rivocp-docker.sh` to use `dbrivocp` instead of `dbispconfig`.

### Added
- Split out from `RivoCP/rivocp` (commit `bfcea5a`) into dedicated `RivoCP/docker` repository.
- Added GitHub Actions CI (`quality.yml`) with ShellCheck, PHP lint, Hadolint, and Trivy misconfig/secret security scan.
- Added GHCR base image build & publish workflow (`release.yml`) using `docker/build-push-action@v7`.
