# Native Linux profile (`dev.conf`)

- Desktop/git: `xdg-open`, `wl-copy`/`xclip`, `notify-send`, `fastfetch`, `code --wait` (editor/diff/merge), `gitbutler.gitconfig`.
- Excluded: `podman`, `podman-compose`, `ufw`, `sshd`, `crowdsec`, `caddy`, `cloudflared`, `tailscale`, `tmux`, `sesh`, `llama-cpp` (`swap` skips on non-VPS).
- Guard: skip WSL tools (`wslpath`, `clip.exe`, `/mnt/c`).
