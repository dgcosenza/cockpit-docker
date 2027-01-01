# Cockpit Web Service for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/cockpit-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/cockpit-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/cockpit-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/cockpit-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/cockpit-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/cockpit-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/cockpit-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/cockpit-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/cockpit-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/cockpit-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/cockpit-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/cockpit-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18824/badge)](https://www.bestpractices.dev/projects/18824)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcockpit%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/cockpit-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcockpit%2Fsupply-chain.json)](https://github.com/dgcosenza/cockpit-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcockpit%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/cockpit-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/cockpit-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/cockpit-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/cockpit-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/cockpit-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/cockpit-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/cockpit-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/cockpit-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/cockpit-docker?label=version&logo=github)](https://github.com/dgcosenza/cockpit-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/cockpit-docker?label=released&logo=github)](https://github.com/dgcosenza/cockpit-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/cockpit-docker?logo=github)](https://github.com/dgcosenza/cockpit-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/cockpit?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/cockpit)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/cockpit/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/cockpit)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/cockpit-docker/pkgs/container/cockpit)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/cockpit-docker/blob/main/LICENSE)
[![Upstream License: LGPL-2.1-or-later](https://img.shields.io/badge/upstream-LGPL--2.1--or--later-green?logo=opensourceinitiative&logoColor=white)](https://github.com/cockpit-project/cockpit/blob/main/LICENSES/LGPL-2.1.txt)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/cockpit-docker?logo=github)](https://github.com/dgcosenza/cockpit-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (DevOps, Git & Tooling):** Web-based Linux server administration bastion (cockpit-ws) that connects over SSH to manage systemd services, logs, storage, networking, and terminals across remote hosts.

A hardened, source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Cockpit Web Service (`cockpit-ws`)](https://cockpit-project.org/), the web-based graphical administration console for Linux servers. Compiled natively from official SHA-256 verified `cockpit-project/cockpit` source tarballs with `cockpit-ws`, `cockpit-tls`, `cockpit-certificate-ensure`, OpenSSH client, and `cockpit.beiboot` (`cockpit-bridge`) so the container acts as a lean, rootless SSH bastion for managing remote Linux hosts. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/cockpit`](https://hub.docker.com/r/dgcosenza/cockpit)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/cockpit`](https://github.com/dgcosenza/cockpit-docker/pkgs/container/cockpit) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/cockpit`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Packaging Repository:** [`dgcosenza/cockpit-docker`](https://github.com/dgcosenza/cockpit-docker)
- **Upstream Application:** [`cockpit-project/cockpit`](https://github.com/cockpit-project/cockpit) (`LGPL-2.1-or-later`)

---

## Overview

`dgcosenza/cockpit` compiles official releases of `cockpit-project/cockpit` from verified source tarballs on `linux/amd64` and `linux/arm64`:

- **Bastion & Multi-Host SSH Ready:** Configured via `/etc/cockpit/cockpit.conf` with `AllowMultiHost = true`, `LoginTo = true`, `RequireHost = true`, `ProtocolHeader = X-Forwarded-Proto`, and `ForwardedForHeader = X-Forwarded-For`, bundled with `openssh-client`, `cockpit-bridge`, `cockpit.beiboot`, and prebuilt Cockpit web UI assets so users can log into any remote Linux server over SSH directly from the containerized web console.
- **Reverse-Proxy Friendly Defaults:** Launches `/usr/libexec/cockpit-ws --no-tls --port=9090` so TLS termination can be handled cleanly by a reverse proxy (nginx, Traefik, Caddy, or Cloudflare Tunnel), while also bundling `/usr/libexec/cockpit-tls` and `/usr/libexec/cockpit-certificate-ensure` for direct TLS setups.
- **Rootless & Read-Only Rootfs Ready:** Runs strictly as `USER 10001:10001` (`cockpit`) with `WORKDIR /var/lib/cockpit`, verified in CI with `--read-only --cap-drop ALL --security-opt no-new-privileges:true --tmpfs /tmp --tmpfs /run`.
- **Lean Flattened Runtime:** Compilers, build headers, and source trees are discarded in Stage 1; Stage 3 flattens the Debian 13 runtime via `FROM scratch` for `100%` Dive efficiency (`0 B` waste).
- **Hardened Supply Chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Cockpit | `375` |
| Cockpit Commit | `eef5145fe0ca` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 60.3 MB, arm64: 60.7 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/cockpit@sha256:58e52878bbf3bfca110260e07dddb0da0eec4377bd4ffff94977d14324f0a032` |
| GHCR mirror | `ghcr.io/dgcosenza/cockpit@sha256:58e52878bbf3bfca110260e07dddb0da0eec4377bd4ffff94977d14324f0a032` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/cockpit@sha256:58e52878bbf3bfca110260e07dddb0da0eec4377bd4ffff94977d14324f0a032` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (37 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-106553`, `CVE-2026-106555`, `CVE-2026-106583`, `CVE-2026-113351`, `CVE-2026-115506`, `CVE-2026-117610`, `CVE-2026-118370`, `CVE-2026-119373`, `CVE-2026-119374` (+27 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/cockpit`), **GHCR** (`ghcr.io/dgcosenza/cockpit`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/cockpit`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/cockpit-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `375-20261227`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `375`) | Moving | Latest Debian 13 rebuild of that Cockpit release. |
| `latest` | Moving | Latest verified Cockpit Web Service build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays. See [`RETENTION.md`](https://github.com/dgcosenza/cockpit-docker/blob/main/RETENTION.md) and the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/cockpit:375@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/cockpit:375@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/cockpit:375@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `cockpit-ws --version`, live HTTP `/ping`, `/`, `/cockpit/static/login.js`, `/cockpit/login`, license notices, and `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `cockpit-ws --version`, live HTTP `/ping`, `/`, `/cockpit/static/login.js`, `/cockpit/login`, license notices, and `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Bastion Mode Behind a Reverse Proxy (Recommended)

Run Cockpit Web Service rootless with a read-only filesystem and bind only to localhost behind your TLS-terminating reverse proxy (nginx, Caddy, Traefik, or Cloudflare Tunnel):

```bash
docker run -d \
  --name cockpit-ws \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  --tmpfs /run:noexec,nosuid,size=16m \
  -p 127.0.0.1:9090:9090 \
  dgcosenza/cockpit:latest
```

When terminating HTTPS at a reverse proxy, set `Origins` in a custom `cockpit.conf` mounted at `/etc/cockpit/cockpit.conf:ro` and pass `--for-tls-proxy --port=9090` as the command:

```ini
[WebService]
Origins = https://cockpit.example.com wss://cockpit.example.com
ProtocolHeader = X-Forwarded-Proto
ForwardedForHeader = X-Forwarded-For
AllowMultiHost = true
LoginTo = true
RequireHost = true

[Negotiate]
action = none
```

```bash
docker run -d \
  --name cockpit-ws \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  --tmpfs /run:noexec,nosuid,size=16m \
  -v "$PWD/cockpit.conf:/etc/cockpit/cockpit.conf:ro" \
  -p 127.0.0.1:9090:9090 \
  dgcosenza/cockpit:latest --for-tls-proxy --port=9090
```

### Hardened Docker Compose

See [`docker-compose.yml`](https://github.com/dgcosenza/cockpit-docker/blob/main/docker-compose.yml) for a hardened bastion setup:

```bash
docker compose up -d
```

---

## Configuration

### Paths, Ports & Environment

| Resource | Default | Purpose |
| --- | --- | --- |
| `/var/lib/cockpit` | `WORKDIR`, owner `cockpit:cockpit` (`10001:10001`) | Rootless home directory (includes `.ssh/` for optional SSH keys or `known_hosts`) |
| `/etc/cockpit/cockpit.conf` | Bastion defaults (`AllowMultiHost = true`, `RequireHost = true`) | Mount your own config file read-only to customize origins, title, or auth commands |
| `/etc/cockpit/ws-certs.d` | Empty directory (`0755`) | Optional PEM certificate mount point when running `/usr/libexec/cockpit-tls` |
| `/etc/cockpit/machines.d` | Empty directory (`0755`) | Optional static machine definitions for the multi-host switcher |
| `9090/tcp` | Exposed HTTP port | Cockpit Web Service listener (`--no-tls --port=9090`) |
| `COCKPIT_PORT` | `9090` | Port checked by `/usr/local/bin/cockpit-healthcheck` |
| `TZ` | `Etc/UTC` | Container timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/cockpit-healthcheck"]
```

`/usr/local/bin/cockpit-healthcheck` is a zero-extra-dependency Python stdlib probe that queries `http://127.0.0.1:${COCKPIT_PORT:-9090}/ping` and verifies HTTP `200 OK` with JSON `{"service": "cockpit"}`. Because Cockpit exempts `/ping` from HTTPS redirection, the probe succeeds under both `--no-tls` and TLS-redirect configurations.

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/cockpit-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/cockpit:latest

gh attestation verify oci://ghcr.io/dgcosenza/cockpit:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/cockpit-docker/blob/main/SECURITY.md) for vulnerability reporting and [`docs/TROUBLESHOOTING.md`](https://github.com/dgcosenza/cockpit-docker/blob/main/docs/TROUBLESHOOTING.md) for operational guidance.

---

## Build Locally

See [`docs/BUILD.md`](https://github.com/dgcosenza/cockpit-docker/blob/main/docs/BUILD.md) for all build arguments and multi-stage details:

```bash
git clone https://github.com/dgcosenza/cockpit-docker.git
cd cockpit-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/cockpit:local \
  .

./tests/smoke.sh dgcosenza/cockpit:local
```

---

## Support

See [`SUPPORT.md`](https://github.com/dgcosenza/cockpit-docker/blob/main/SUPPORT.md) for community support channels and voluntary maintenance donations.

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/cockpit-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** Cockpit (`LGPL-2.1-or-later`, with Python bridge/beiboot modules under `GPL-3.0-or-later` and bundled web assets under permissive licenses) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/cockpit-docker/blob/main/THIRD-PARTY-NOTICES.md) and [Cockpit upstream licenses](https://github.com/cockpit-project/cockpit/tree/main/LICENSES).
