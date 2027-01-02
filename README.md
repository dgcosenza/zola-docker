# Zola for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/zola-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/zola-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/zola-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/zola-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/zola-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/zola-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/zola-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/zola-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/zola-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/zola-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/zola-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/zola-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18819/badge)](https://www.bestpractices.dev/projects/18819)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fzola%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/zola-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fzola%2Fsupply-chain.json)](https://github.com/dgcosenza/zola-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fzola%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/zola-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/zola-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/zola-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/zola-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/zola-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/zola-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/zola-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/zola-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/zola-docker?label=version&logo=github)](https://github.com/dgcosenza/zola-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/zola-docker?label=released&logo=github)](https://github.com/dgcosenza/zola-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/zola-docker?logo=github)](https://github.com/dgcosenza/zola-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/zola?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/zola)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/zola/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/zola)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/zola-docker/pkgs/container/zola)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/zola-docker/blob/main/LICENSE)
[![Upstream License: EUPL-1.2](https://img.shields.io/badge/upstream-EUPL--1.2-green?logo=opensourceinitiative&logoColor=white)](https://github.com/getzola/zola/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/zola-docker?logo=github)](https://github.com/dgcosenza/zola-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (DevOps, Git & Tooling):** Single-binary Rust static site generator with built-in Sass compilation, syntax highlighting, and search indexing for fast zero-dependency docs and blogs.

A hardened, source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Zola](https://www.getzola.org/), the fast single-binary Rust static site generator with built-in Tera templates, Grass Sass compilation, syntax highlighting, image processing, link checking, and live-reload preview server. Compiled natively from official Rust source with updated dependencies and copied into a minimal flattened runtime stage. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/zola`](https://hub.docker.com/r/dgcosenza/zola)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/zola`](https://github.com/dgcosenza/zola-docker/pkgs/container/zola) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/zola`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/zola-docker`](https://github.com/dgcosenza/zola-docker)
- **Upstream Application:** [`getzola/zola`](https://github.com/getzola/zola) (`EUPL-1.2`, pre-0.22 code `MIT`)

---

## Overview

`dgcosenza/zola` builds official releases of `zola` from Rust source on `linux/amd64` and `linux/arm64` with every built-in feature ready out of the box:

- **Batteries-included static site generation:** Tera 2 templates, pure-Rust Grass Sass compilation, syntax highlighting, AVIF/WebP image resizing, HTML minification, search indexing, internal/external link checking, and live-reload `zola serve`.
- **Rootless & read-only rootfs ready:** Runs strictly as `USER 10001:10001` (`zola`) with `WORKDIR /site`, verified with `--network none --read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Lean flattened runtime:** Compilers, CMake, Cargo caches, and build headers are excluded from the final image; the runtime keeps only `ca-certificates`, `tzdata`, upstream license notices, and the stripped `/usr/local/bin/zola` binary.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Zola | `0.23.6` |
| Rust | `1.101.0` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 48.9 MB, arm64: 48.8 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/zola@sha256:69438dbec387f7cf365769b61115f5c100a2ac1d0c86bddcc9c2306f7b4c214a` |
| GHCR mirror | `ghcr.io/dgcosenza/zola@sha256:69438dbec387f7cf365769b61115f5c100a2ac1d0c86bddcc9c2306f7b4c214a` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/zola@sha256:69438dbec387f7cf365769b61115f5c100a2ac1d0c86bddcc9c2306f7b4c214a` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (17 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-146838`, `CVE-2026-154739`, `CVE-2026-154740`, `CVE-2026-159452`, `CVE-2026-16742` (+7 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/zola`), **GHCR** (`ghcr.io/dgcosenza/zola`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/zola`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/zola-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `0.23.6-20261226`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `0.23.6`) | Moving | Latest Debian 13 rebuild of that Zola release. |
| `latest` | Moving | Latest verified Zola build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/zola:0.23.6@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/zola:0.23.6@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/zola:0.23.6@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `zola --version`, `zola check`, `zola build --minify` with Sass + Tera, live `zola serve`, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `zola --version`, `zola check`, `zola build --minify` with Sass + Tera, live `zola serve`, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Build a Static Site (Offline, Read-Only Source)

Mount your site source read-only at `/site` and write generated HTML/CSS/assets to a dedicated writable output directory (owned by UID/GID `10001` or matching your `--user` override):

```bash
mkdir -p "$PWD/public"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=64m \
  -u "$(id -u):$(id -g)" \
  -v "$PWD/site:/site:ro" \
  -v "$PWD/public:/output" \
  dgcosenza/zola:latest build --minify --output-dir /output --force
```

### Validate Internal & External Links

```bash
docker run --rm \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -v "$PWD/site:/site:ro" \
  dgcosenza/zola:latest check
```

For air-gapped CI validation without network access:

```bash
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -v "$PWD/site:/site:ro" \
  dgcosenza/zola:latest check --skip-external-links
```

### Run Live-Reload Preview Server (`zola serve`)

Mount your site read-only at `/site` and point `--output-dir` to `/tmp/public` so the container remains completely read-only:

```bash
docker run --rm -it \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=64m \
  -v "$PWD/site:/site:ro" \
  -p 127.0.0.1:1111:1111 \
  dgcosenza/zola:latest serve --interface 0.0.0.0 --port 1111 --output-dir /tmp/public --force --drafts
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/zola-docker/blob/main/docker-compose.example.yml) for a hardened `zola serve` development setup:

```bash
docker compose -f docker-compose.example.yml up
```

---

## Configuration

### Paths, Ports & Environment

| Resource | Default | Purpose |
| --- | --- | --- |
| `/site` | `WORKDIR` & `VOLUME`, owner `zola:zola` (`10001:10001`) | Mount point for your Zola project (`config.toml` / `zola.toml`, `content/`, `sass/`, `templates/`, `static/`) |
| `1111/tcp` | Exposed preview port | Default `zola serve` HTTP and live-reload listener port |
| `TZ` | `Etc/UTC` | Container timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/zola", "--version"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/zola-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/zola:latest

gh attestation verify oci://ghcr.io/dgcosenza/zola:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/zola-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/zola-docker.git
cd zola-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/zola:local \
  .

./tests/smoke.sh dgcosenza/zola:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/zola-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** Zola (`EUPL-1.2` for code introduced after `0.22`; pre-`0.22` code remains `MIT`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/zola-docker/blob/main/THIRD-PARTY-NOTICES.md) and [Zola upstream license](https://github.com/getzola/zola/blob/master/LICENSE).
