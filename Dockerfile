# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG COCKPIT_VERSION=375
ARG COCKPIT_SHA256=54dd59acf2183dd3e2f35c6417572d2aa68b4528b3c28aa91eb07da4def557bd
ARG COCKPIT_COMMIT=eef5145fe0caaf1a312ec8f3b5d300fb8a242a0b

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/cockpit-docker"

# ---- Stage 1: compile Cockpit Web Service from verified upstream tarball ---
FROM ${DEBIAN_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive
ARG COCKPIT_VERSION
ARG COCKPIT_SHA256=""

WORKDIR /src

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        gcc \
        gettext \
        libc6-dev \
        libcrypt-dev \
        libglib2.0-dev \
        libgnutls28-dev \
        libjson-glib-dev \
        libkrb5-dev \
        libpam0g-dev \
        libsystemd-dev \
        make \
        pkgconf \
        python3 \
        xz-utils; \
    curl --retry 4 --retry-delay 5 --retry-all-errors --connect-timeout 15 --max-time 180 \
        -fsSLo /tmp/cockpit.tar.xz \
        "https://github.com/cockpit-project/cockpit/releases/download/${COCKPIT_VERSION}/cockpit-${COCKPIT_VERSION}.tar.xz"; \
    if [ -n "${COCKPIT_SHA256}" ]; then \
        echo "${COCKPIT_SHA256}  /tmp/cockpit.tar.xz" | sha256sum -c -; \
    fi; \
    tar -xJf /tmp/cockpit.tar.xz --strip-components=1 -C /src; \
    rm -f /tmp/cockpit.tar.xz; \
    ./configure \
        --prefix=/usr \
        --libexecdir=/usr/libexec \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-doc \
        --enable-debug=no \
        --enable-multihost \
        --enable-selinux-policy=no \
        --with-admin-group=root \
        --with-systemdunitdir=/usr/lib/systemd/system; \
    make -j"$(nproc)" cockpit-ws cockpit-tls cockpit-certificate-ensure; \
    strip --strip-unneeded cockpit-ws cockpit-tls cockpit-certificate-ensure; \
    install -d /out/usr/bin /out/usr/libexec /out/usr/lib/python3/dist-packages /out/usr/share/cockpit/branding/default /out/usr/share/cockpit/branding/debian /opt/notices; \
    install -m 0755 cockpit-ws /out/usr/libexec/cockpit-ws; \
    install -m 0755 cockpit-tls /out/usr/libexec/cockpit-tls; \
    install -m 0755 cockpit-certificate-ensure /out/usr/libexec/cockpit-certificate-ensure; \
    find /src/dist -mindepth 2 -type f ! -name '*.LEGAL.txt' ! -path '/src/dist/playground/*' -exec sh -c ' \
        for f do \
            rel="${f#/src/dist/}"; \
            install -D -m 0644 "$f" "/out/usr/share/cockpit/${rel}"; \
        done \
    ' _ {} +; \
    install -m 0644 \
        /src/src/branding/default/apple-touch-icon.png \
        /src/src/branding/default/branding.css \
        /src/src/branding/default/brand-large.png \
        /src/src/branding/default/favicon.ico \
        /src/src/branding/default/logo.png \
        /out/usr/share/cockpit/branding/default/; \
    install -m 0644 /src/src/branding/debian/branding.css /out/usr/share/cockpit/branding/debian/branding.css; \
    install -m 0644 /src/src/branding/default/logo.png /out/usr/share/cockpit/branding/debian/logo.png; \
    install -m 0644 /src/src/branding/default/favicon.ico /out/usr/share/cockpit/branding/debian/favicon.ico; \
    WHEEL_PATH="$(python3 /src/src/build_backend.py --wheel /src /tmp/wheel)"; \
    python3 -c 'import sys, zipfile; zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])' "${WHEEL_PATH}" /out/usr/lib/python3/dist-packages; \
    chmod -R a+rX /out/usr/lib/python3/dist-packages; \
    printf '#!/usr/bin/python3\nimport sys\nfrom cockpit.bridge import main\nif __name__ == "__main__":\n    sys.exit(main())\n' > /out/usr/bin/cockpit-bridge; \
    chmod 0755 /out/usr/bin/cockpit-bridge; \
    printf '#!/usr/bin/python3\nimport sys\nfrom cockpit._vendor.ferny.interaction_client import main\nif __name__ == "__main__":\n    sys.exit(main())\n' > /out/usr/libexec/cockpit-askpass; \
    chmod 0755 /out/usr/libexec/cockpit-askpass; \
    install -m 0644 /src/LICENSES/LGPL-2.1.txt /opt/notices/COPYING; \
    install -m 0644 /src/LICENSES/LGPL-2.1.txt /opt/notices/LGPL-2.1.txt; \
    install -m 0644 /src/LICENSES/GPL-3.0.txt /opt/notices/GPL-3.0.txt; \
    install -m 0644 /src/LICENSES/MIT.txt /opt/notices/MIT.txt; \
    install -m 0644 /src/LICENSES/BSD-3-Clause.txt /opt/notices/BSD-3-Clause.txt; \
    install -m 0644 /src/AUTHORS /opt/notices/AUTHORS; \
    ldd /out/usr/libexec/cockpit-ws /out/usr/libexec/cockpit-tls /out/usr/libexec/cockpit-certificate-ensure

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        libglib2.0-0t64 \
        libgnutls30t64 \
        libjson-glib-1.0-0 \
        libsystemd0 \
        openssh-client \
        python3 \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /usr/share/man/* /usr/share/info/*; \
    groupadd --gid 10001 cockpit; \
    useradd --uid 10001 --gid 10001 --home-dir /var/lib/cockpit --create-home --shell /usr/sbin/nologin cockpit; \
    install -d -o 10001 -g 10001 -m 0755 /var/lib/cockpit; \
    install -d -o 10001 -g 10001 -m 0700 /var/lib/cockpit/.ssh; \
    install -d -m 0755 /etc/cockpit /etc/cockpit/ws-certs.d /etc/cockpit/machines.d

COPY --from=builder /out/usr/ /usr/
COPY --from=builder /opt/notices/ /usr/share/doc/cockpit-notices/
COPY --chmod=0644 config/cockpit.conf /etc/cockpit/cockpit.conf
COPY --chmod=0755 scripts/cockpit-healthcheck /usr/local/bin/cockpit-healthcheck

RUN set -eux; \
    if ldd /usr/libexec/cockpit-ws /usr/libexec/cockpit-tls /usr/libexec/cockpit-certificate-ensure | grep -F "not found"; then exit 1; fi; \
    /usr/libexec/cockpit-ws --version; \
    PYTHONDONTWRITEBYTECODE=1 /usr/bin/cockpit-bridge --version; \
    PYTHONDONTWRITEBYTECODE=1 python3 -c "import cockpit, cockpit.beiboot; print(cockpit.__version__)"; \
    /usr/bin/ssh -V; \
    test -x /usr/libexec/cockpit-askpass; \
    test -r /usr/share/cockpit/static/login.html; \
    test -r /usr/share/doc/cockpit-notices/COPYING; \
    test -r /etc/cockpit/cockpit.conf

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG COCKPIT_VERSION
ARG COCKPIT_COMMIT=""
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    HOME=/var/lib/cockpit \
    PYTHONDONTWRITEBYTECODE=1 \
    XDG_CACHE_HOME=/tmp/.cache \
    TZ=Etc/UTC

WORKDIR /var/lib/cockpit
EXPOSE 9090/tcp

USER 10001:10001

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/cockpit-healthcheck"]

ENTRYPOINT ["/usr/libexec/cockpit-ws"]
CMD ["--no-tls", "--port=9090"]

LABEL org.opencontainers.image.title="Cockpit Web Service (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Cockpit Web Service (cockpit-ws) bastion container compiled from official source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/cockpit" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${COCKPIT_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT AND LGPL-2.1-or-later" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.cockpit.upstream_version="${COCKPIT_VERSION}" \
      io.github.dgcosenza.cockpit.upstream_commit="${COCKPIT_COMMIT}"
