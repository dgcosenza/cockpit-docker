#!/usr/bin/env bash
# Smoke test for dgcosenza/cockpit.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 10001):
#   1. Non-root UID/GID 10001, WORKDIR /var/lib/cockpit, cockpit-ws --version
#      matching EXPECTED_VERSION, cockpit-bridge --version, cockpit.beiboot
#      import, ssh client presence, and bundled LGPL-2.1 license notices under
#      /usr/share/doc/cockpit-notices/.
#   2. Live cockpit-ws --no-tls --port=9090 daemon under --read-only
#      --cap-drop ALL --security-opt no-new-privileges:true with --tmpfs /tmp
#      and --tmpfs /run:
#        - GET /ping returns HTTP 200 JSON {"service": "cockpit"}
#        - GET / returns HTTP 200 Cockpit login HTML with bastion/multihost flags
#        - GET /cockpit/static/login.js returns HTTP 200 static JS
#        - GET /cockpit/login (unauthenticated) returns HTTP 401 auth challenge
#   3. Built-in Docker HEALTHCHECK reporting healthy under hardened flags.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/cockpit:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-cockpit-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify rootless UID/GID 10001, WORKDIR, binaries, and bundled notices"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  --tmpfs /run:noexec,nosuid,size=16m \
  -e EXPECTED_VERSION="$EXPECTED_VERSION" \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "10001"
    test "$(id -g)" = "10001"
    test "$(pwd)" = "/var/lib/cockpit"

    WS_VER="$(/usr/libexec/cockpit-ws --version)"
    echo "$WS_VER"
    if [ -n "${EXPECTED_VERSION}" ]; then
      printf "%s\n" "$WS_VER" | grep -qF "Version: ${EXPECTED_VERSION}"
    else
      printf "%s\n" "$WS_VER" | grep -qE "Version: [0-9]+(\.[0-9]+)*"
    fi

    BRIDGE_VER="$(cockpit-bridge --version)"
    echo "$BRIDGE_VER"
    if [ -n "${EXPECTED_VERSION}" ]; then
      printf "%s\n" "$BRIDGE_VER" | grep -qF "Version: ${EXPECTED_VERSION}"
    fi

    python3 -c "import cockpit, cockpit.beiboot; print(cockpit.__version__)"
    ssh -V
    test -x /usr/libexec/cockpit-tls
    test -x /usr/libexec/cockpit-certificate-ensure
    test -x /usr/libexec/cockpit-askpass
    test -x /usr/local/bin/cockpit-healthcheck

    test -r /etc/cockpit/cockpit.conf
    grep -qF "AllowMultiHost = true" /etc/cockpit/cockpit.conf

    test -r /usr/share/doc/cockpit-notices/COPYING
    grep -qF "GNU LESSER GENERAL PUBLIC LICENSE" /usr/share/doc/cockpit-notices/COPYING
    test -r /usr/share/doc/cockpit-notices/LGPL-2.1.txt
  '

echo "== 2. Verify configured HEALTHCHECK metadata"
HC_TEST="$(docker image inspect --format='{{json .Config.Healthcheck.Test}}' "$IMAGE")"
echo "Configured HEALTHCHECK: ${HC_TEST}"
grep -qF '"/usr/local/bin/cockpit-healthcheck"' <<< "$HC_TEST"

echo "== 3. Start cockpit-ws under --read-only --cap-drop ALL and verify HTTP endpoints & HEALTHCHECK"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  --tmpfs /run:noexec,nosuid,size=16m \
  --health-interval=2s \
  --health-start-period=1s \
  --health-timeout=5s \
  --health-retries=5 \
  "$IMAGE" >/dev/null

for _ in $(seq 1 25); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME" >&2 || true; docker inspect -f '{{json .State.Health}}' "$NAME" >&2 || true; exit 1; }
  sleep 2
done

test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker inspect -f '{{.State.Running}}' "$NAME")" = "true"
test "$(docker exec "$NAME" id -u)" = "10001"
test "$(docker exec "$NAME" id -g)" = "10001"

echo "== 4. Verify live HTTP responses (/ping, /, /cockpit/static/login.js, /cockpit/login)"
docker exec "$NAME" python3 - <<'PY'
import json
import urllib.error
import urllib.request

# 1. /ping -> 200 OK JSON {"service": "cockpit"}
with urllib.request.urlopen("http://127.0.0.1:9090/ping", timeout=5) as resp:
    assert resp.status == 200, f"Unexpected /ping status: {resp.status}"
    body = json.loads(resp.read().decode("utf-8"))
    assert body.get("service") == "cockpit", f"Unexpected /ping payload: {body}"
    print(f"GET /ping -> {resp.status} {body}")

# 2. / -> 200 OK Cockpit login HTML with bastion / multihost environment injected
with urllib.request.urlopen("http://127.0.0.1:9090/", timeout=5) as resp:
    assert resp.status == 200, f"Unexpected / status: {resp.status}"
    ctype = resp.headers.get("Content-Type", "")
    assert "text/html" in ctype, f"Unexpected Content-Type: {ctype}"
    html = resp.read().decode("utf-8")
    assert "login-user-input" in html, "Missing login form input in / HTML"
    assert "cockpit/static/login.js" in html, "Missing login.js reference in / HTML"
    assert '"allow_multihost":true' in html, "AllowMultiHost not enabled in environment"
    assert '"connect":true' in html, "Remote SSH LoginTo not enabled in environment"
    assert '"require_host":true' in html, "Bastion RequireHost not enabled in environment"
    print(f"GET / -> {resp.status} text/html ({len(html)} bytes, multihost+connect+require_host verified)")

# 3. /cockpit/static/login.js -> 200 OK static JS asset
with urllib.request.urlopen("http://127.0.0.1:9090/cockpit/static/login.js", timeout=5) as resp:
    assert resp.status == 200, f"Unexpected login.js status: {resp.status}"
    js = resp.read()
    assert len(js) > 1000, f"Unexpectedly small login.js: {len(js)} bytes"
    print(f"GET /cockpit/static/login.js -> {resp.status} ({len(js)} bytes)")

# 4. /cockpit/login (unauthenticated) -> 401 auth required/disabled response
try:
    with urllib.request.urlopen("http://127.0.0.1:9090/cockpit/login", timeout=5) as resp:
        raise AssertionError(f"Expected 401 for unauthenticated /cockpit/login, got {resp.status}")
except urllib.error.HTTPError as exc:
    assert exc.code == 401, f"Expected 401 for unauthenticated /cockpit/login, got {exc.code}"
    print(f"GET /cockpit/login (unauthenticated) -> {exc.code} {exc.reason}")
PY

echo "Smoke test passed."
