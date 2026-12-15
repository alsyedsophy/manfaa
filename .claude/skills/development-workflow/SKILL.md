---
name: development-workflow
description: Use when planning, implementing, modifying, debugging, or reviewing development tasks in the Manfaa repository.
---

# Manfaa Development Workflow

## Before Implementation

1. Understand the requested task.
2. Inspect the existing project structure and related code.
3. Read relevant documentation.
4. Identify affected components.
5. Check whether existing functionality can be reused.
6. Present a short implementation plan when the task involves multiple changes.

## During Implementation

- Follow the architecture of the affected project.
- Keep responsibilities clearly separated.
- Avoid unnecessary abstractions and dependencies.
- Avoid unrelated modifications.
- Preserve existing naming conventions.
- Handle errors and validation explicitly.
- Do not duplicate existing functionality.

## Code Changes

- Do not rewrite entire modules when a focused change is sufficient.
- Do not create files without a clear responsibility.
- Do not modify database structures without explaining the impact.
- Do not introduce breaking API changes without identifying affected mobile features.

## After Implementation

- Review all modified files.
- Check consistency with project documentation.
- Run relevant tests and validation commands.
- Report what was changed.
- Report tests performed and their results.
- Mention any remaining issues.

## Working Style

- Work incrementally.
- Prefer small, reviewable changes.
- Do not proceed with unrelated tasks.
- Ask for approval before making significant architectural or business-rule changes.