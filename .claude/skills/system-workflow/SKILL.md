---
name: system-workflow
description: Use when implementing or modifying workflows involving Tenant, Owner, Admin, equipment listings, rental requests, rentals, pickup, return, extensions, or complaints.
---

# Manfaa System Workflow

Before implementing a workflow:

1. Read `docs/system-workflow.md`.
2. Identify the current stage of the operation.
3. Identify the actor responsible for the next action.
4. Identify the conditions required to move to the next stage.
5. Ensure the backend controls and validates the transition.

## Workflow Principles

- Do not skip workflow stages.
- Do not activate a rental before confirmed pickup.
- Do not consider an accepted request an active rental.
- Do not update rental deadlines before extension approval.
- Do not complete a rental before confirmed return.
- Do not allow users to perform actions outside their permissions.

## Cross-Platform Consistency

The mobile application must reflect the backend workflow.

- Flutter must not independently determine authoritative rental states.
- Laravel is responsible for validating operations and state transitions.
- Mobile screens and actions must respect the permissions and statuses returned by the backend.

## Workflow Changes

When a requested change affects an existing workflow:

- Identify affected stages.
- Identify affected user roles.
- Identify affected backend and mobile features.
- Explain the impact before making broad changes.