# Headless VPS profile (`dev-server.conf`)

Keep SSH access and running services intact.

- Headless: no GUI, `fastfetch`, clipboard, or VS Code (`EDITOR=${EDITOR:-vi}`). Skip `xdg-open`, `code --wait`, `notify-send`.
- Containers: `podman`, `podman-compose` (invoke them in `bash -c` instead of `docker`).
- Local AI: `llama-cpp` (`llama`, `llama-cli`, `llama-server` user service on `127.0.0.1:8080`); `ollama` excluded.
- Server/net: `tmux` (`sesh`, `tm`), `ufw`, `crowdsec`, `sshd`, `tailscale` (exit-node), `cloudflared`, `caddy`, `bore`, `mosh`, `swap`.
- History: `HISTTIMEFORMAT` audit logs (50k/100k); leave untouched unless the user asks.
- Guard: ask permission before editing `ufw` (`/etc/ufw/*`), `sshd`, `sysctl`, `crowdsec`, `caddy`, `tailscale` routes, `systemd` units, ports, or live `podman` workloads.
- Project vault: when `$PROJECT_VAULT` is set, treat it as a local synced copy (do not run ad-hoc syncs without permission).
