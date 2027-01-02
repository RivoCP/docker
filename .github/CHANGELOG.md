# Changelog

All notable changes to **RivoCP Docker** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased]

## [1.0.0] - 2027-01-02

### Changed
- **Debian 13 (Trixie) Default Base Image & Hardening (`Dockerfile`, `compose.yaml`, `rivocp-docker.sh`):** Switched default `BASE_IMAGE` from `debian:12` to `debian:13` with `apt-get upgrade -y --no-install-recommends`, added `gnupg`, `lsb-release`, `apt-transport-https`, `jq`, and `sudo` for PHP 8.6 (Sury), CrowdSec, Caddy, and `rivocp-update`, and added systemd container drop-ins (`PrivateUsers=false`) for `crowdsec.service` alongside `redis-server.service`.
- **Caddy Webserver, HTTP/3 QUIC & CrowdSec Fleet Agent Support (`rivocp-docker.sh`, `compose.yaml`, `post-install.sh`, `README.md`):** Added `caddy` (`--use-caddy`) to `rivocp-docker.sh` (`install`/`system`/`write_ini`), made `RIVOCP_CHANNEL` configurable (default `stable`), exposed `443/udp` (HTTP/3 QUIC) and `8095/tcp` (`crowdsec-node-agent`) in `compose.yaml`, made `rar` optional in `post-install.sh`, and ensured `/var/log/rivocp/auth.log` + `filament:assets` readiness.
- **CI & Security Alignment (`quality.yml`, `security.yml`):** Upgraded PHP lint stage to PHP 8.6 and enabled `ignore-unfixed: true` on `aquasecurity/trivy-action`.

## [0.0.3] - 2026-12-11

### Changed
- **Licensing (`LICENSE`, `README.md`):** Switched `RivoCP/docker` to **GNU Affero General Public License v3.0 or later (`AGPL-3.0-or-later`)** under `RivoCP Project`.
