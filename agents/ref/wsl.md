# WSL2 profile (`dev.conf`)

- Net: Windows `.wslconfig` sets `networkingMode=mirrored`, `firewall=true`, `dnsTunneling=true`, `hostAddressLoopback=true` (`memory=13GB`, `processors=6`); WSL and Windows share `localhost` ports (`hostip`/`wslip` in interactive bash).
- Desktop/git: `code --wait` (editor/diff/merge), `fastfetch`, `gitbutler.gitconfig`.
- Excluded: `podman`, `podman-compose`, `ufw`, `sshd`, `crowdsec`, `caddy`, `cloudflared`, `tailscale`, `tmux`, `sesh`, `llama-cpp` (`swap` skips on non-VPS).
- Guard: ask permission before touching `/mnt/<drive>`, `%USERPROFILE%`, `.wslconfig`, `wslpath`, `*.exe` (`powershell.exe`, `cmd.exe`, `explorer.exe`, `clip.exe`), or Windows binaries on `$PATH` (`/mnt/c/.../docker`, `code`, `dotnet`).
- Project vault: when `$PROJECT_VAULT` symlinks to a Windows cloud-synced folder, exempt it from the `/mnt/<drive>` gate when following `$PROJECT_VAULT/AGENT.md`.
