# Changelog

All notable changes to `dgcosenza/cockpit` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [375] - 2026-12-27

### Initial Hardened Multi-Arch Release
- Added hardened, source-built, rootless multi-arch (`linux/amd64`, `linux/arm64`) Cockpit Web Service (`cockpit-ws` `375`) bastion image on Debian 13 (`trixie-slim`).
- Compiled `cockpit-ws`, `cockpit-tls`, and `cockpit-certificate-ensure` from official SHA-256 verified `cockpit-project/cockpit` source tarballs with prebuilt Cockpit web UI modules, `cockpit-bridge` (`cockpit.beiboot`), and `openssh-client` for remote Linux SSH bastion management.
- Configured native rootless `USER 10001:10001` (`cockpit`), `WORKDIR /var/lib/cockpit`, `EXPOSE 9090/tcp`, `/etc/cockpit/cockpit.conf` (`AllowMultiHost = true`, `LoginTo = true`, `RequireHost = true`), zero-dependency `/usr/local/bin/cockpit-healthcheck`, and flattened `FROM scratch` final stage for 100% Dive efficiency.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
