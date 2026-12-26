# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following third-party open-source software under their respective upstream licenses:

## Upstream Application

- **Zola** (`getzola/zola`)
  - Project URL: https://www.getzola.org/
  - Repository: https://github.com/getzola/zola
  - License: `EUPL-1.2` for code introduced after version `0.22` (https://github.com/getzola/zola/blob/master/LICENSE); code existing prior to commit `3c9131db0d203640b6d5619ca1f75ce1e0d49d8f` remains licensed under the `MIT` License (https://github.com/getzola/zola/blob/master/LICENSE-MIT).
  - In-image copies: `/usr/share/doc/zola-notices/LICENSE` and `/usr/share/doc/zola-notices/LICENSE-MIT`

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `tzdata`, and glibc runtime) and statically linked Rust and C libraries (`tera`, `grass`, `pulldown-cmark`, `giallo`, `onig_sys`, `image`, `webp`, `libwebp-sys`, `axum`, `tokio`, `reqwest`, `rustls`, `aws-lc-rs`, `clap`, `serde`, `toml`, `zstd`, and transitive dependencies): Various open-source licenses (EUPL-1.2, MIT, Apache-2.0, BSD, ISC, GPL, LGPL); full package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
