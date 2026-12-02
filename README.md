# Skills personalizadas

- [luna-slave](skills/luna-slave/SKILL.md) delega tarefas específicas a subagentes GPT Luna e mantém as decisões técnicas com o agente principal.
- [likeimfive](skills/likeimfive/SKILL.md) explica mudanças no código, bugs e decisões técnicas em linguagem simples, sem exigir conhecimento do projeto.
- [noslop](skills/noslop/SKILL.md) ajuda a questionar premissas, seguir os padrões do projeto e fazer a menor mudança que resolve o problema.

## Instalar ou atualizar

Requer Bash, `curl`, `tar` e `rsync`. No Windows, use WSL. Execute um dos comandos abaixo em qualquer diretório, sem clone ou login.

**Codex**

```bash
(installer=$(curl -qfsSL https://raw.githubusercontent.com/leandro-nearo/agent-skills/main/install.sh) && bash -s -- codex <<< "$installer")
```

**Claude Code**

```bash
(installer=$(curl -qfsSL https://raw.githubusercontent.com/leandro-nearo/agent-skills/main/install.sh) && bash -s -- claude <<< "$installer")
```

**Codex e Claude Code**

```bash
(installer=$(curl -qfsSL https://raw.githubusercontent.com/leandro-nearo/agent-skills/main/install.sh) && bash -s -- both <<< "$installer")
```

Os comandos instalam ou atualizam as três skills e preservam arquivos locais adicionais. Os destinos padrão são `~/.codex/skills` e `~/.claude/skills`, com suporte a `CODEX_HOME` e `CLAUDE_CONFIG_DIR`.
