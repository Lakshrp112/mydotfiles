# Installed tools and paths

Shared across `dev.conf` and `dev-server.conf` unless a profile ref overrides them.

## Installed
- Files/search: `rg`, `fd`, `eza`, `bat`/`batcat`, `sd`, `jq`, `rip`, `rsync`, `rclone`, `just`, `direnv`, `hyperfine`, `grex`
- Python: `uv` (`~/.local/bin/uv`) manages `python3`/`python` (`~/.local/bin/`), packages, venvs (`uv run`, `uv pip`, `uv venv`, `uv tool`); interactive shells auto-source `.venv`/`venv`
- Runtimes: `mise` (`~/.local/share/mise/shims`) manages `node` (LTS), `bun` (`~/.local/share/bun`), `go`, `rust` (`~/.local/share/cargo`); `sdkman` (`~/.local/share/sdkman`) manages `java`, `kotlin` (lazy)
- C/C++: `clang`, `clang++` (`CC=clang`, `CXX=clang++`), `cmake`, `ninja`, `ccache`, `gdb`, `gcc`, `g++`
- Git: `git` (`main`, `pull.rebase=true`, `rerere`, `delta`, `git-lfs`), `gh`, `but` (GitButler)
- AI CLIs: `agy` (`antigravity`), `codex` (note `~/.codex/AGENTS.override.md` overrides `AGENTS.md`), `opencode`, `copilot`
- Net/diag/sec: `btm`, `dust`, `duf`, `procs`, `gping`, `bandwhich`, `ncdu`, `inxi`, `lshw`, `croc`, `bore`, `mosh`, `age`, `gopass`, `ssh`, `ttyd`

## Excluded (absent by default)
`deno`, `docker`, `docker-compose`, `ollama`, `claude-code-cli`, `cursor-cli`, `grok-build`, `kilo-code-cli`, `muse-code`, `dokploy`, `dotnet`, `tldr` (`tealdeer`), `xh`, `herdr`

## Extra `bash -c` paths
`~/.local/bin`, `~/.local/share/mise/shims`, `~/.local/share/bun/bin`, `~/.opencode/bin`, `~/.atuin/bin`, `~/.local/share/cargo/bin`, `~/.local/share/sdkman/candidates/*/current/bin`, `/usr/lib/ccache`
