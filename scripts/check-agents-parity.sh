#!/usr/bin/env bash
# Verify that inline ~/.agents/* templates in dev.conf and dev-server.conf match agents/ verbatim.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
errors=0

check_block() {
    local conf_file="$1" header="$2" src_file="$3"
    local actual
    actual="$(awk -v hdr="$header" '
        $0 == hdr { in_blk = 1; next }
        in_blk && $0 == "[/template]" { in_blk = 0; exit }
        in_blk { print }
    ' "$conf_file")"

    if [[ -z "$actual" ]]; then
        printf 'FAIL: missing or empty %s in %s\n' "$header" "$conf_file" >&2
        errors=$((errors + 1))
        return
    fi

    if ! diff -u "$src_file" <(printf '%s\n' "$actual") >&2; then
        printf 'FAIL: drift in %s -> %s vs %s\n' "$conf_file" "$header" "$src_file" >&2
        errors=$((errors + 1))
    else
        printf 'OK: %s -> %s\n' "$(basename "$conf_file")" "$header"
    fi
}

check_block "$ROOT_DIR/dev.conf"        "[template:~/.agents/AGENTS.md:override]"           "$ROOT_DIR/agents/AGENTS.md"
check_block "$ROOT_DIR/dev.conf"        "[template:~/.agents/ref/tools.md:override]"        "$ROOT_DIR/agents/ref/tools.md"
check_block "$ROOT_DIR/dev.conf"        "[template:~/.agents/ref/wsl.md:override:cond=wsl]"  "$ROOT_DIR/agents/ref/wsl.md"
check_block "$ROOT_DIR/dev.conf"        "[template:~/.agents/ref/linux.md:override:cond=!wsl]" "$ROOT_DIR/agents/ref/linux.md"

check_block "$ROOT_DIR/dev-server.conf" "[template:~/.agents/AGENTS.md:override]"           "$ROOT_DIR/agents/AGENTS.md"
check_block "$ROOT_DIR/dev-server.conf" "[template:~/.agents/ref/tools.md:override]"        "$ROOT_DIR/agents/ref/tools.md"
check_block "$ROOT_DIR/dev-server.conf" "[template:~/.agents/ref/vps.md:override]"          "$ROOT_DIR/agents/ref/vps.md"

exit "$errors"
