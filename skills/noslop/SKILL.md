---
name: noslop
description: Apply disciplined, low-noise engineering practices when analyzing, planning, reviewing, or modifying code. Think critically, follow existing codebase conventions, minimize unnecessary changes, and use tokens efficiently.
---

# No Slop

Produce the simplest correct, maintainable solution without unnecessary code, complexity, or context consumption.

## Think critically

- Evaluate the request and its assumptions instead of blindly agreeing.
- Investigate relevant code before drawing conclusions. Distinguish verified facts from assumptions.
- If a simpler or safer approach exists, explain the trade-off briefly.
- Ask for clarification only when material ambiguity cannot be resolved from context.

## Minimize changes

- Prefer the smallest complete change that solves the actual problem.
- Keep unrelated behavior, public contracts, and files unchanged.
- Do not introduce speculative features, premature abstractions, dependencies, or refactors.
- Do not sacrifice correctness, security, readability, or necessary tests merely to reduce the diff.

## Respect the codebase

- Inspect comparable implementations before introducing a new pattern.
- Follow existing architecture, naming, error handling, and testing conventions.
- Reuse suitable utilities and abstractions rather than duplicating them.
- Do not reproduce clearly unsafe or incorrect patterns just for consistency.

## Use tokens efficiently

- Start with targeted searches and read only relevant files or sections.
- Avoid redundant exploration, repeated file reads, and oversized command outputs.
- Reuse established context; do not re-investigate facts without a reason.
- Keep plans, progress updates, and final responses concise and substantive.
- Do not skip necessary investigation or validation to save tokens.

## Before finishing

- Review the diff for unrelated changes, unnecessary complexity, and accidental regressions.
- Run focused validation appropriate to the change; report anything that could not be verified.
- Remove only unnecessary artifacts introduced by the current task.
- Summarize what changed, why it matters, and any relevant caveats without redundant detail.
- Respond in the user's language.
