# Changelog

All notable changes to **RivoCP Docker** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased]

### Added
- Split out from `RivoCP/rivocp` (commit `bfcea5a`) into dedicated `RivoCP/docker` repository.
- Added GitHub Actions CI (`quality.yml`) with ShellCheck, PHP lint, Hadolint, and Trivy misconfig/secret security scan.
- Added GHCR base image build & publish workflow (`release.yml`) using `docker/build-push-action@v7`.
