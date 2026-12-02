# Skills personalizadas

Este repositório contém [luna-slave](skills/luna-slave/SKILL.md), [likeimfive](skills/likeimfive/SKILL.md) e [noslop](skills/noslop/SKILL.md).

## Instalar ou atualizar

Execute o comando do destino desejado em qualquer diretório. Você precisa de Bash, `curl`, `tar` e `rsync`. O comando baixa as skills da branch `main` e funciona sem clone ou autenticação.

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

O instalador cria as skills ausentes e sobrescreve os arquivos que também existem neste repositório. Ele preserva outras skills e arquivos locais adicionais.

Os destinos padrão são `~/.codex/skills` e `~/.claude/skills`. Se você configurar `CODEX_HOME` ou `CLAUDE_CONFIG_DIR`, o instalador usa a pasta `skills` dentro do diretório configurado.
