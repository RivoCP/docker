# Changelog

All notable changes to **RivoCP Docker** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased]

### Security
- Added [`SECURITY.md`](SECURITY.md), [`.github/CODEOWNERS`](.github/CODEOWNERS), [`.github/dependabot.yml`](.github/dependabot.yml), and dedicated [`.github/workflows/security.yml`](.github/workflows/security.yml) (CodeQL `actions`, Trivy IaC/vuln/secret SARIF scan, OpenSSF Scorecard) with `step-security/harden-runner@v2`, least-privilege permissions, and SLSA build provenance attestations (`actions/attest-build-provenance@v4`) in `release.yml`.
- Upgraded branding assets ([`.github/assets/logo.png`](.github/assets/logo.png), [`.github/assets/logo.svg`](.github/assets/logo.svg), [`.github/assets/social-banner.png`](.github/assets/social-banner.png)) to the new RivoCP flowing-R multi-server cluster identity (< 1 MB).

### Changed
- **Full Runtime Cutover to 100% RivoCP Paths & Keys:** Updated `rivocp-auto.ini`, `rivocp-docker.sh`, and `post-install.sh` to `/usr/local/rivocp`, `/var/log/rivocp`, `/root/rivocp_src`, `rivoserver.*`, and `mysql_rivocp_user=rivocp`.
- **Default Database Renamed to `dbrivocp`:** Updated `rivocp-auto.ini`, `post-install.sh`, and `rivocp-docker.sh` to use `dbrivocp` instead of `dbispconfig`.

### Added
- Split out from `RivoCP/rivocp` (commit `bfcea5a`) into dedicated `RivoCP/docker` repository.
- Added GitHub Actions CI (`quality.yml`) with ShellCheck, PHP lint, Hadolint, and Trivy misconfig/secret security scan.
- Added GHCR base image build & publish workflow (`release.yml`) using `docker/build-push-action@v7`.
