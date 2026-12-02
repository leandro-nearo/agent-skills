#!/usr/bin/env bash
set -euo pipefail

codex_dir="${CODEX_HOME:-$HOME/.codex}/skills"
claude_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"

case "${1:-}" in
  codex) targets=("$codex_dir") ;;
  claude) targets=("$claude_dir") ;;
  both) targets=("$codex_dir" "$claude_dir") ;;
  *)
    printf 'Uso: bash install.sh {codex|claude|both}\n' >&2
    exit 2
    ;;
esac

if [[ -n "${BASH_SOURCE[0]:-}" ]]; then
  repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
else
  repo_dir="$(mktemp -d)"
  trap 'rm -rf -- "$repo_dir"' EXIT
  curl -qfsSL https://github.com/leandro-nearo/agent-skills/archive/refs/heads/main.tar.gz |
    tar -xz -C "$repo_dir" --strip-components=1
fi

for target in "${targets[@]}"; do
  mkdir -p -- "$target"
  rsync --recursive --checksum --delay-updates --keep-dirlinks -- "$repo_dir/skills/" "$target/"
  printf 'Skills instaladas ou atualizadas em %s\n' "$target"
done
