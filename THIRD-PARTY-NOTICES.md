# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following open-source software under their respective licenses:

## Upstream Application

- **Cockpit** (`cockpit-project/cockpit`)
  - Repository: https://github.com/cockpit-project/cockpit
  - Website: https://cockpit-project.org/
  - License: `LGPL-2.1-or-later` (`cockpit-ws`, `cockpit-tls`, `cockpit-certificate-ensure`, and web UI assets), with `cockpit.bridge` / `cockpit.beiboot` Python modules under `GPL-3.0-or-later` and vendored components under `MIT` and `BSD-3-Clause` (https://github.com/cockpit-project/cockpit/tree/main/LICENSES)
  - In-image copies: `/usr/share/doc/cockpit-notices/COPYING`, `/usr/share/doc/cockpit-notices/LGPL-2.1.txt`, `/usr/share/doc/cockpit-notices/GPL-3.0.txt`, `/usr/share/doc/cockpit-notices/MIT.txt`, `/usr/share/doc/cockpit-notices/BSD-3-Clause.txt`, and `/usr/share/doc/cockpit-notices/AUTHORS`

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `tzdata`, `libglib2.0-0t64`, `libjson-glib-1.0-0`, `libgnutls30t64`, `libsystemd0`, `openssh-client`, `python3`, and core system runtime): Various open-source licenses (LGPL, GPL, MIT, Apache-2.0, BSD, ISC). Complete package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
