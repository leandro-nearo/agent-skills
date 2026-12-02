---
name: luna-slave
description: Use when the user asks to delegate implementation or operational tasks to GPT Luna subagents while minimizing token consumption and keeping technical decisions with the main agent.
disable-model-invocation: false
---

# Luna Slave

Delegate narrowly scoped execution to **GPT Luna with high reasoning effort** when this model and effort setting are available in the agent runtime. If unavailable, report the limitation; do not silently substitute another model.

## Accessing Luna from Claude Code

Luna is **not** an Agent-tool model (those are Claude only). It is a model of the **Codex CLI** (`codex`, installed at `~/.local/bin/codex`), reached through the Bash tool. Slugs are listed in `~/.codex/models_cache.json`; use `gpt-6-luna` (fallback `gpt-5.6-luna`). `~/.local/bin/codex-y` is just `codex --yolo "$@"` (no sandbox, no approvals); prefer explicit `codex exec` with a sandbox instead.

Dispatch non-interactively from the target repo:

```bash
codex exec -m gpt-6-luna -c model_reasoning_effort=high \
  -s workspace-write -C <repo-path> "<dispatch prompt>" \
  > <scratchpad>/luna-<task>.log 2>&1; echo "exit=$?"
```

- `-s read-only` for investigation-only tasks; `workspace-write` for edits. Use `codex-y` / `--yolo` only if the user asks.
- Add `--skip-git-repo-check` when the directory is not a git repo.
- Redirect output to a log in the scratchpad and read only its tail (the final answer is printed last). Run long tasks with `run_in_background`.
- Parallel tasks: separate `codex exec` processes only when files do not overlap.
- Projects may forbid repo-wide lint/tests/builds for Codex (they crash the session); always specify focused verification commands in the dispatch.
- Sanity check if access is in doubt: `codex exec --skip-git-repo-check -m gpt-6-luna -c model_reasoning_effort=high -s read-only "Reply only: OK"`.

## Responsibilities

- **Main agent:** inspect context, decide approach, specify changes, coordinate parallel work, review diffs and validate outcomes.
- **Luna agent:** execute precisely scoped instructions, run specified checks, and report results. No independent architecture, product, design, or scope decisions.

## Workflow

1. Resolve technical choices and ambiguity before delegating. Inspect only the context needed to write actionable instructions.
2. Split work into small, testable tasks. Run agents concurrently only when files and shared state do not overlap.
3. Dispatch with exact paths, implementation steps, preserved behavior, acceptance criteria, and verification commands. Send essential context only.
4. Instruct the agent to stop and report if an essential decision is missing. No unsolicited refactors, dependencies, API changes, or feature additions.
5. Require short factual responses: changed files, summary, test status, blockers. Avoid full logs and repeated source listings.
6. Inspect changes and verification evidence yourself. Delegate follow-up corrections with the same precision.
7. Skip delegation when coordination would cost more than direct execution.

## Dispatch template

```text
Execute exactly this task. Do not change scope or make architecture,
product or design decisions. If a required decision is missing, stop.

Objective: [measurable outcome]
Allowed files: [exact paths]
Implementation: [precise steps and expected behavior]
Preserve: [contracts, behavior and untouched areas]
Acceptance: [observable completion criteria]
Verification: [specific checks or commands]

Report only: files changed, summary (max 5 lines), check results,
and blockers. Do not paste entire files or verbose logs.
```

**Principle:** The main agent decides; Luna executes. Optimize total token usage, including the cost of coordination and rework.
