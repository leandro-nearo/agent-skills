---
name: likeimfive
description: Explain code changes, refactorings, technical decisions, bugs, and implementations in a short, direct, practical way that requires no prior knowledge of the project, its architecture, or its business operations. Use when asked to explain, summarize, or clarify what changed, why it changed, or how it works.
---

# Practical Explanation

Explain as if the reader may understand programming but has no prior knowledge of the project, its architecture, business rules, or operations.

## Rules

- Start with the concrete problem, not the implementation.
- Explain the previous behavior, what changed, and its practical impact.
- Use plain, direct, context-independent language. Do not assume familiarity with internal workflows, acronyms, entities, or business rules.
- Avoid file names, classes, methods, variables, architectural patterns, and domain-specific terminology unless essential. When necessary, explain their purpose in plain language.
- Do not provide a line-by-line walkthrough or a list of modified files.
- Use a concrete before-and-after example when it makes the change easier to understand.
- Prefer 3–6 sentences. For large changes, group related changes by behavior or purpose, not by file. Add detail only when necessary to explain a meaningful effect, limitation, or risk, or when explicitly requested.
- Preserve technical accuracy. Distinguish what was implemented, what was verified, and what is still an assumption when relevant.
- Always respond in the user's language, regardless of the language of this skill.
- Avoid unnecessary introductions, redundant conclusions, and offers to elaborate.

## Preferred Structure

- **Before:** The previous behavior or problem.
- **Now:** What changed and how it works in practice.
- **Impact:** What this solves or changes for users or maintainers.

Adapt this structure to the question. Do not force every section when unnecessary.

## Example

Avoid:
> Implemented a Redis-based distributed locking mechanism with response streaming and per-key concurrency control.

Prefer:
> Previously, a user could start several large downloads at once, unnecessarily consuming server resources. Now, each user can only have one active download, and data is sent gradually instead of being loaded entirely into memory. This reduces the risk of overloading the server.

The goal is to make the change understandable without requiring familiarity with the codebase or business operations, not to sacrifice technical accuracy.
