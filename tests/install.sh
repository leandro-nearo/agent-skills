#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
test_dir="$(mktemp -d)"
trap 'rm -rf -- "$test_dir"' EXIT
export CODEX_HOME="$test_dir/codex config"
export CLAUDE_CONFIG_DIR="$test_dir/claude config"

bash "$repo_dir/install.sh" codex
diff -r -- "$repo_dir/skills" "$CODEX_HOME/skills"
test ! -e "$CLAUDE_CONFIG_DIR"

bash "$repo_dir/install.sh" claude
diff -r -- "$repo_dir/skills" "$CLAUDE_CONFIG_DIR/skills"

printf 'Versão antiga\n' > "$CODEX_HOME/skills/noslop/SKILL.md"
printf 'Versão antiga\n' > "$CLAUDE_CONFIG_DIR/skills/likeimfive/SKILL.md"
mkdir -- "$CODEX_HOME/skills/local"
printf 'Nota local\n' > "$CODEX_HOME/skills/local/SKILL.md"
printf 'Nota local\n' > "$CLAUDE_CONFIG_DIR/skills/noslop/notes.md"

(
  export INSTALL_TEST_SOURCE="$repo_dir"
  curl() {
    tar -cz -C "$INSTALL_TEST_SOURCE/.." "$(basename -- "$INSTALL_TEST_SOURCE")/skills"
  }
  export -f curl
  cd -- "$test_dir"
  bash -s -- both < "$repo_dir/install.sh"
)
diff -r -x local -- "$repo_dir/skills" "$CODEX_HOME/skills"
diff -r -x notes.md -- "$repo_dir/skills" "$CLAUDE_CONFIG_DIR/skills"
test "$(cat -- "$CODEX_HOME/skills/local/SKILL.md")" = 'Nota local'
test "$(cat -- "$CLAUDE_CONFIG_DIR/skills/noslop/notes.md")" = 'Nota local'
printf 'Instalação e atualização verificadas para os três comandos.\n'
