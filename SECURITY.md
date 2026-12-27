# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade` and the latest stable release of `cockpit-project/cockpit`.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/cockpit-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, bastion configuration, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in Cockpit itself should be reported upstream following the Cockpit Project security policy at <https://github.com/cockpit-project/cockpit/security/policy>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and bundled libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `cockpit` (`10001:10001`), verified with `--read-only`, `--cap-drop ALL`, `--security-opt no-new-privileges:true`, `--tmpfs /tmp`, and `--tmpfs /run`, with compilers, headers, `cockpit-session`, and source trees excluded from the final image.

## Hardening recommendations

* Pin CI/CD and production references by `@sha256:<digest>`.
* Run with `--read-only`, `--cap-drop ALL`, `--security-opt no-new-privileges:true`, and `noexec,nosuid` tmpfs mounts on `/tmp` and `/run`.
* Terminate TLS at a hardened reverse proxy (nginx, Caddy, Traefik, or Cloudflare Tunnel), bind port `9090` to `127.0.0.1`, mount a custom `cockpit.conf` with strict `Origins = https://cockpit.example.com wss://cockpit.example.com` set to your public hostname, and pass `--for-tls-proxy --port=9090`.
* Mount any SSH `known_hosts` or identity files read-only (`:ro`) and restrict outbound SSH traffic to managed hosts.
