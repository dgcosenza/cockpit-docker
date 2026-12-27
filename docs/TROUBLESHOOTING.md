# Troubleshooting

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/cockpit-docker#readme).

- **WebSocket or login rejected behind a reverse proxy (`403` / `Origin` error):** Cockpit validates the `Origin` header for WebSocket upgrades. Mount a custom `/etc/cockpit/cockpit.conf` specifying `Origins = https://cockpit.example.com wss://cockpit.example.com` and run with `--for-tls-proxy --port=9090`. Ensure your reverse proxy forwards `Host`, `X-Forwarded-Proto`, `Upgrade`, and `Connection: upgrade` headers.
- **Permission denied on temporary SSH files under `--read-only`:** Cockpit's `cockpit.beiboot` SSH helper creates temporary known-hosts files in `/tmp`. Always mount `--tmpfs /tmp:noexec,nosuid,size=32m` and `--tmpfs /run:noexec,nosuid,size=16m` when running with `--read-only`.
- **Target Linux host shows "The cockpit package is not installed":** Cockpit's `beiboot` mode automatically runs `cockpit-bridge` on supported Linux distributions via Python 3 over SSH if the target lacks `cockpit-bridge`, or uses the target's native `cockpit-bridge` package when installed. Ensure `python3` or `cockpit-bridge` is present on the target Linux host.
- **Custom port healthcheck fails:** If you override `CMD` to listen on a port other than `9090` (for example `--no-tls --port=8080`), also pass `-e COCKPIT_PORT=8080` so `/usr/local/bin/cockpit-healthcheck` probes the matching port.
- **Direct TLS without a reverse proxy:** Mount a combined PEM certificate and key readable by UID `10001` into `/etc/cockpit/ws-certs.d/` and override the entrypoint to `/usr/libexec/cockpit-tls` if you need native GnuTLS termination instead of reverse-proxy TLS termination.
- **Unauthenticated `GET /cockpit/login` returns HTTP `401`:** This is expected Cockpit behavior. Use `GET /ping` (returns HTTP `200` JSON `{"service": "cockpit"}`) for unauthenticated load-balancer and liveness health checks.
