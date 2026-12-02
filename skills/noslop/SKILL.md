---
name: noslop
description: Use when planning, reviewing, or making a code change that needs careful scope control or must preserve existing behavior.
---

# No Slop

Make the smallest complete change that meets the user's goal. Keep the code easy to read, change, and verify.

## Find the need

- Identify the expected result and the behavior that must stay the same. For a bug, trace one failing input through the normal entry point before you choose a fix.
- Read the affected callers and the nearest comparable code. Expand the search only to answer a specific open question that changes the decision.
- For an unresolved choice that changes the result or is hard to reverse, ask one focused question. For a routine choice, follow the local convention and state any assumption that affects the result.

## Choose the change

- Correct the cause at the narrowest point that covers the affected callers. Change shared code when the callers need the same behavior. For example, if only one caller needs different output from a formatter, make that change at the caller.
- Reuse a project helper when its contract fits. Use a direct change when it is easier to follow. Add a dependency, helper, or option only for a current requirement you can name.
- Check affected callers, old data, and error paths as applicable. Follow the project's naming, error handling, and test conventions. Preserve user changes outside the task.

## Verify and report

- Run the smallest check that distinguishes the expected behavior from the old behavior. Include a caller when a shared change can affect its result. If you cannot run a check, name the gap.
- Review the diff against the goal and remove unrelated changes you introduced. In the user's language, report the result, the evidence, and any limit that affects use.
