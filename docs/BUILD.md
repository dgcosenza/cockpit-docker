# Building from source

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/cockpit-docker#readme).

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

| Build Arg | Default | Purpose |
| --- | --- | --- |
| `DEBIAN_BASE` | `debian:trixie-slim@sha256:<digest>` (pinned in `Dockerfile`) | Official Debian 13 slim base for both builder and runtime stages. |
| `COCKPIT_VERSION` | `375` | Upstream `cockpit-project/cockpit` release version. |
| `COCKPIT_SHA256` | `54dd59acf2183dd3e2f35c6417572d2aa68b4528b3c28aa91eb07da4def557bd` | SHA-256 checksum of official `cockpit-${COCKPIT_VERSION}.tar.xz` tarball. |
| `COCKPIT_COMMIT` | `eef5145fe0caaf1a312ec8f3b5d300fb8a242a0b` | Upstream Git commit SHA for OCI metadata labels. |
| `IMAGE_CREATED` | `""` | RFC 3339 UTC build timestamp. |
| `IMAGE_REVISION` | `""` | Packaging repository Git SHA. |
| `IMAGE_SOURCE` | `https://github.com/dgcosenza/cockpit-docker` | Source URL for OCI labels. |

**Multi-stage build:** (1) `builder` downloads and SHA-256 verifies the official `cockpit-${COCKPIT_VERSION}.tar.xz` tarball, configures with `--prefix=/usr --libexecdir=/usr/libexec --sysconfdir=/etc --localstatedir=/var --disable-doc --enable-debug=no --enable-multihost --enable-selinux-policy=no`, compiles and strips `cockpit-ws`, `cockpit-tls`, and `cockpit-certificate-ensure`, stages prebuilt Cockpit web UI bundles (`dist/` excluding `playground/`) and branding, builds and unpacks the pure-Python `cockpit` package (`cockpit.beiboot` + `cockpit-bridge` + `cockpit-askpass`), and stages upstream license notices under `/opt/notices/`; (2) `os-base` upgrades Debian 13 (`apt-get upgrade`), installs minimal runtime dependencies (`ca-certificates`, `tzdata`, `libglib2.0-0t64`, `libjson-glib-1.0-0`, `libgnutls30t64`, `libsystemd0`, `openssh-client`, `python3`), creates rootless user `cockpit` (`10001:10001`, `WORKDIR /var/lib/cockpit`), installs `/etc/cockpit/cockpit.conf` and `/usr/local/bin/cockpit-healthcheck`, and verifies shared library resolution (`ldd`) and CLI binaries; (3) final `FROM scratch` stage flattens the rootfs for 100% Dive efficiency (`0 B` waste) and runs as `USER 10001:10001`.
