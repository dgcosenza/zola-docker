#!/usr/bin/env bash
# Smoke test for dgcosenza/zola.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 10001):
#   1. Default ENTRYPOINT/CMD (--help) under --network none --read-only --cap-drop ALL.
#   2. Non-root UID/GID 10001, WORKDIR /site, zola --version matching EXPECTED_VERSION,
#      bundled upstream EUPL-1.2 and MIT license notices, minimal Zola site build with
#      built-in Grass Sass compilation and Tera template rendering, plus zola check.
#   3. Live zola serve startup on localhost with a read-only mounted site under
#      --network none --read-only --cap-drop ALL and Docker HEALTHCHECK passing.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/zola:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-zola-smoke}"
SITE_DIR="$(mktemp -d)"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
  rm -rf "$SITE_DIR"
}
trap cleanup EXIT

echo "== 1. Verify default ENTRYPOINT/CMD under --network none --read-only --cap-drop ALL"
HELP_OUT="$(docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  "$IMAGE")"
grep -qF "zola" <<< "$HELP_OUT"
grep -qF "build" <<< "$HELP_OUT"
grep -qF "serve" <<< "$HELP_OUT"
grep -qF "check" <<< "$HELP_OUT"
grep -qF "init" <<< "$HELP_OUT"

echo "== 2. Verify rootless UID/GID 10001, version, notices, zola check, and zola build"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=64m \
  -e EXPECTED_VERSION="$EXPECTED_VERSION" \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "10001"
    test "$(id -g)" = "10001"
    test "$(pwd)" = "/site"

    ZOLA_VER="$(zola --version)"
    echo "$ZOLA_VER"
    if [ -n "${EXPECTED_VERSION}" ]; then
      printf "%s\n" "$ZOLA_VER" | grep -qF "zola ${EXPECTED_VERSION#v}"
    else
      printf "%s\n" "$ZOLA_VER" | grep -qE "zola [0-9]+\.[0-9]+\.[0-9]+"
    fi

    test -r /usr/share/doc/zola-notices/LICENSE
    grep -qF "EUROPEAN UNION PUBLIC LICENCE" /usr/share/doc/zola-notices/LICENSE
    test -r /usr/share/doc/zola-notices/LICENSE-MIT
    grep -qF "MIT License" /usr/share/doc/zola-notices/LICENSE-MIT

    mkdir -p /tmp/smoke-site/content /tmp/smoke-site/sass /tmp/smoke-site/templates
    cat > /tmp/smoke-site/config.toml <<EOF
base_url = "https://example.invalid"
title = "FNX Zola Smoke"
compile_sass = true
build_search_index = false
EOF

    cat > /tmp/smoke-site/content/_index.md <<EOF
+++
title = "Smoke Home"
+++
Hello from hardened rootless Zola!
EOF

    cat > /tmp/smoke-site/sass/main.scss <<EOF
\$brand: #1d4ed8;
body {
  .hero {
    color: \$brand;
  }
}
EOF

    cat > /tmp/smoke-site/templates/index.html <<EOF
<!doctype html>
<html>
<head>
<title>{{ config.title }}</title>
<link rel="stylesheet" href="{{ get_url(path="main.css") }}">
</head>
<body>
<main class="hero"><h1>{{ section.title }}</h1>{{ section.content | safe }}</main>
</body>
</html>
EOF

    zola --root /tmp/smoke-site check --skip-external-links
    zola --root /tmp/smoke-site build --minify -o /tmp/smoke-out

    test -s /tmp/smoke-out/index.html
    grep -qF "Smoke Home" /tmp/smoke-out/index.html
    grep -qF "Hello from hardened rootless Zola!" /tmp/smoke-out/index.html
    test -s /tmp/smoke-out/main.css
    grep -qF "#1d4ed8" /tmp/smoke-out/main.css
  '

echo "== 3. Verify live zola serve and Docker HEALTHCHECK under hardened flags"
mkdir -p "${SITE_DIR}/content" "${SITE_DIR}/sass" "${SITE_DIR}/templates"
cat > "${SITE_DIR}/config.toml" <<'EOF'
base_url = "http://127.0.0.1:1111"
title = "FNX Zola Serve Smoke"
compile_sass = true
build_search_index = false
EOF
cat > "${SITE_DIR}/content/_index.md" <<'EOF'
+++
title = "Serve Ready"
+++
Serving hardened rootless Zola.
EOF
cat > "${SITE_DIR}/sass/main.scss" <<'EOF'
$accent: #16a34a;
main {
  .status {
    color: $accent;
  }
}
EOF
cat > "${SITE_DIR}/templates/index.html" <<'EOF'
<!doctype html>
<html>
<head><title>{{ config.title }}</title></head>
<body><main><p class="status">{{ section.title }}</p></main></body>
</html>
EOF
chmod -R a+rX "$SITE_DIR"

docker run -d --name "$NAME" \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=64m \
  -v "${SITE_DIR}:/site:ro" \
  "$IMAGE" serve --interface 127.0.0.1 --port 1111 --output-dir /tmp/public --force >/dev/null

started=false
for _ in $(seq 1 20); do
  LOGS="$(docker logs "$NAME" 2>&1 || true)"
  if grep -qF "Web server is available at" <<< "$LOGS"; then
    started=true
    break
  fi
  if [ "$(docker inspect -f '{{.State.Running}}' "$NAME")" != "true" ]; then
    docker logs "$NAME" >&2 || true
    exit 1
  fi
  sleep 1
done
if [ "$started" != "true" ]; then
  echo "ERROR: zola serve did not report web server readiness" >&2
  docker logs "$NAME" >&2 || true
  exit 1
fi

for _ in $(seq 1 25); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME" >&2 || true; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker inspect -f '{{.State.Running}}' "$NAME")" = "true"
test "$(docker exec "$NAME" id -u)" = "10001"
test "$(docker exec "$NAME" id -g)" = "10001"
echo "Smoke test passed."
