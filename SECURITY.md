# Security Policy

## Reporting a Vulnerability

**Please do NOT report security vulnerabilities through public GitHub Issues or Pull Requests.**

Report security issues privately via **GitHub Private Vulnerability Reporting**:

👉 **[Report a vulnerability privately](https://github.com/RivoCP/docker/security/advisories/new)**

- **Acknowledgement:** Within 48 hours
- **Initial Triage:** Within 7 days
- **Container & Supply-Chain Security:** Automated Hadolint, ShellCheck, Trivy IaC/secret/vulnerability SARIF scanning, CodeQL (`actions`), OpenSSF Scorecard, least-privilege GitHub Actions with `step-security/harden-runner`, and SLSA build provenance attestations (`actions/attest-build-provenance`).
