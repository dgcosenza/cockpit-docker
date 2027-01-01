# Changelog

All notable changes to `dgcosenza/cockpit` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [375] - 2027-01-01

### Automated Daily Build
- Verified components: Cockpit `375`, Cockpit Commit `eef5145fe0ca`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (37 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/cockpit@sha256:58e52878bbf3bfca110260e07dddb0da0eec4377bd4ffff94977d14324f0a032` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [375] - 2026-12-31

### Automated Daily Build
- Verified components: Cockpit `375`, Cockpit Commit `eef5145fe0ca`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (37 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/cockpit@sha256:91bc6c2bf935238c42413180218cc31a108978648bbaee9bc2f2a85d90f96c1f` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [375] - 2026-12-30

### Automated Daily Build
- Verified components: Cockpit `375`, Cockpit Commit `eef5145fe0ca`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (36 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/cockpit@sha256:efdced747576371ba3886a803866f45d7904231300407e5154893da051d3a886` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [375] - 2026-12-29

### Automated Daily Build
- Verified components: Cockpit `375`, Cockpit Commit `eef5145fe0ca`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (36 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/cockpit@sha256:10531ac784ff9bd49d3a3f857cc16a277cd736d60befd251ff01fef3c1d39341` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [375] - 2026-12-28

### Automated Daily Build
- Verified components: Cockpit `375`, Cockpit Commit `eef5145fe0ca`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (36 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/cockpit@sha256:0c2f1aba23ee11aa73474cb6c4ce2c22b58da05ae32eced15d17d350dbd90a4c` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [375] - 2026-12-27

### Automated Daily Build
- Verified components: Cockpit `375`, Cockpit Commit `eef5145fe0ca`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (36 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/cockpit@sha256:b896f94cfb6907fe0900a8c0af7b6c22641703c08e45019e174155eb1055a206` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
## [375] - 2026-12-27

### Initial Hardened Multi-Arch Release
- Added hardened, source-built, rootless multi-arch (`linux/amd64`, `linux/arm64`) Cockpit Web Service (`cockpit-ws` `375`) bastion image on Debian 13 (`trixie-slim`).
- Compiled `cockpit-ws`, `cockpit-tls`, and `cockpit-certificate-ensure` from official SHA-256 verified `cockpit-project/cockpit` source tarballs with prebuilt Cockpit web UI modules, `cockpit-bridge` (`cockpit.beiboot`), and `openssh-client` for remote Linux SSH bastion management.
- Configured native rootless `USER 10001:10001` (`cockpit`), `WORKDIR /var/lib/cockpit`, `EXPOSE 9090/tcp`, `/etc/cockpit/cockpit.conf` (`AllowMultiHost = true`, `LoginTo = true`, `RequireHost = true`), zero-dependency `/usr/local/bin/cockpit-healthcheck`, and flattened `FROM scratch` final stage for 100% Dive efficiency.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
