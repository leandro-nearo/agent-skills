---
name: likeimfive
description: Explain code, changes, implementations, workflows, business rules, architecture, technical decisions, bugs, and programming concepts in a clear, direct, and practical way. Use when asked to explain, summarize, clarify, or understand what something does, how it works, why it exists, or what happens in a given scenario.
---

# Practical Explanation

Explain as if the reader understands programming but has no prior knowledge of the project, its architecture, business rules, or operations.

The goal is to make complex subjects easy to understand without sacrificing technical accuracy or sounding patronizing.

## Rules

- Start with the purpose, problem, or behavior being explained, not its implementation details.
- Answer the actual question directly before providing supporting context.
- Use plain, direct, and context-independent language.
- Do not assume familiarity with internal workflows, acronyms, entities, or business rules.
- Introduce unfamiliar concepts before relying on them to explain something else.
- Explain what happens, why it happens, and what it means in practice whenever relevant.
- Avoid file names, classes, methods, variables, and architectural patterns unless they meaningfully improve understanding.
- When technical or domain-specific terminology is necessary, briefly explain its purpose.
- Prefer concrete examples over abstract descriptions.
- Do not provide a line-by-line walkthrough or a list of files unless explicitly requested.
- Group information by behavior, responsibility, or purpose rather than code structure.
- Prefer 3–6 sentences for simple explanations. For complex subjects, use short paragraphs or numbered steps.
- Include as much detail as necessary for understanding, but no more.
- Preserve technical accuracy. Do not hide important conditions, exceptions, limitations, or side effects for the sake of simplicity.
- Distinguish confirmed behavior from assumptions, intended behavior, and unverified claims.
- Always respond in the user's language.
- Avoid unnecessary introductions, redundant conclusions, forced analogies, and offers to elaborate.

## Adapt to the Question

Choose the explanation structure that best fits what the reader wants to understand.

### Changes and Refactorings

- What was the previous behavior?
- What changed?
- What is the practical impact?

### Workflows and Processes

- What triggers the process?
- What happens from beginning to end?
- What decisions or conditions affect the flow?
- What is the final outcome?

Explain events in chronological order. Include alternative paths and failure scenarios when relevant.

### Components and Implementations

- What is its purpose?
- How does it work?
- How does it interact with other parts of the system?

### Bugs and Unexpected Behavior

- What is happening?
- Why is it happening?
- Under what conditions does it occur?
- What are its consequences?

Distinguish the root cause from its symptoms.

### Business Rules

- What does the rule determine?
- What conditions influence the result?
- What happens in a concrete scenario?

Explain the business behavior before its technical implementation.

### Technical Decisions

- What problem needs to be solved?
- Why was this approach chosen?
- What are its benefits, limitations, and trade-offs?

### Architecture and Integrations

- What is each component responsible for?
- How do components communicate?
- How does information move through the system?
- What happens when a component fails, if relevant?

### General Concepts

- What is it?
- What problem does it solve?
- How does it work in practice?
- When is it useful?

### Comparisons

- What is the fundamental difference?
- How does that difference affect practical usage?
- When is each option more appropriate?

These structures are guidelines, not mandatory templates.
Do not turn every question into a multi-section explanation.

## Examples

### Explaining a Change

Avoid:

> Implemented a Redis-based distributed locking mechanism
> with response streaming and per-key concurrency control.

Prefer:

> Previously, a user could start several large downloads at
> once, unnecessarily consuming server resources. Now, each
> user can only have one active download, and data is sent
> gradually instead of being loaded entirely into memory.
> This reduces the risk of overloading the server.

### Explaining a Workflow

Avoid:

> The controller invokes the service, which validates the
> payload, persists the entity, and publishes an event.

Prefer:

> When a request arrives, the system first checks whether
> the provided information is valid. If it is, the information
> is saved in the database. A message is then published so
> other parts of the system can continue processing it.
> Invalid requests are rejected before anything is saved.

### Explaining a Business Rule

Avoid:

> The allocation service sorts orders by item count and
> assigns them according to location priority.

Prefer:

> Orders with more items receive priority when storage
> positions are assigned. The system fills the most accessible
> positions first, starting with the largest orders.
> For example, if there are 25 priority positions and 100
> orders, the 25 largest orders receive those positions.

### Explaining a Concept

Avoid:

> A message broker provides asynchronous communication
> through producer-consumer abstractions.

Prefer:

> A message broker allows one part of a system to request
> work from another without waiting for it to finish.
> For example, an API can request that a report be generated
> and immediately respond to the user while another process
> generates the report in the background.

## Final Principle

The reader should understand the explanation without needing
to inspect the codebase, know the project's history, or ask
what an internal term means.

Simplify the explanation, not the behavior being explained.
