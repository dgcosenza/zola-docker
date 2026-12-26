# Changelog

All notable changes to `dgcosenza/zola` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [0.23.6] - 2026-12-26

### Initial Hardened Multi-Arch Release
- Added hardened, source-built, rootless multi-arch (`linux/amd64`, `linux/arm64`) Zola (`0.23.6`) image on Debian 13 (`trixie-slim`).
- Compiled from official Rust source with updated crate dependencies (`cargo update`), stripped `/usr/local/bin/zola` binary, minimal runtime libraries (`ca-certificates`, `tzdata`), native `USER 10001:10001` (`zola`), `WORKDIR /site`, `EXPOSE 1111/tcp`, and flattened `FROM scratch` final stage for maximum Dive efficiency.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
