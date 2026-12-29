# syntax=docker/dockerfile:1.7

ARG RUST_BASE=rust:1.100.1-slim-trixie@sha256:ad7ede69a91f2774ba938f9beeb7971568f056854f269b7be7b27cfb4d72062e
ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG ZOLA_VERSION=0.23.6

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/zola-docker"

# ---- Stage 1: compile official Zola from Rust source -----------------------
FROM ${RUST_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG ZOLA_VERSION
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /src

RUN set -eux; \
    expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        cmake \
        git \
        pkg-config; \
    rm -rf /var/lib/apt/lists/*; \
    git clone --depth 1 --branch "v${ZOLA_VERSION}" https://github.com/getzola/zola.git /src; \
    rm -rf /src/.git /src/rust-toolchain /src/rust-toolchain.toml; \
    cargo update; \
    cargo build --release; \
    install -d /out /opt/notices; \
    install -m 0755 target/release/zola /out/zola; \
    strip --strip-all /out/zola; \
    install -m 0644 LICENSE /opt/notices/LICENSE; \
    install -m 0644 LICENSE-MIT /opt/notices/LICENSE-MIT

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    groupadd --gid 10001 zola; \
    useradd --uid 10001 --gid 10001 --home-dir /site --create-home --shell /usr/sbin/nologin zola; \
    chmod 0755 /site

COPY --from=builder /out/zola /usr/local/bin/zola
COPY --from=builder /opt/notices/ /usr/share/doc/zola-notices/

RUN set -eux; \
    ldd /usr/local/bin/zola; \
    if ldd /usr/local/bin/zola | grep 'not found'; then exit 1; fi; \
    /usr/local/bin/zola --version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG ZOLA_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC

WORKDIR /site
VOLUME ["/site"]
EXPOSE 1111/tcp

USER 10001:10001

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/zola", "--version"]

ENTRYPOINT ["zola"]
CMD ["--help"]

LABEL org.opencontainers.image.title="Zola (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Zola static site generator compiled from Rust source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/zola" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${ZOLA_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT AND EUPL-1.2" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.zola.upstream_version="${ZOLA_VERSION}"
