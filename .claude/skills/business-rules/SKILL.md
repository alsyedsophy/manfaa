---
name: business-rules
description: Use when implementing, modifying, or reviewing any Manfaa feature that affects business rules, user permissions, rental operations, or account behavior.
---

# Manfaa Business Rules

Before implementing a feature that affects business behavior:

1. Read `docs/business-rules.md`.
2. Identify the business rules related to the requested task.
3. Preserve all existing rules unless the user explicitly approves a change.
4. Do not introduce new business behavior based on assumptions.

## Critical Rules

- Every registered user has exactly one account type: Tenant or Owner.
- Account type cannot be changed after registration.
- Both Tenant and Owner must pass identity verification before accessing rental services.
- Equipment and Listing are separate concepts.
- Rental Request and Rental are separate concepts.
- Accepting a rental request does not activate a rental.
- A rental starts only after documented and confirmed pickup.
- Pickup and return require photo evidence.
- Rental deadlines change only after an approved extension.
- Business-critical decisions must be enforced by the backend.

## Implementation Requirements

- Respect user roles and permissions.
- Validate state transitions.
- Prevent unauthorized actions.
- Preserve important operational history and evidence.
- Do not implement online payments, commissions, or automatic late fees unless explicitly requested.

## Conflict Handling

If a requested implementation conflicts with an existing business rule:

- Stop before implementing the conflicting behavior.
- Explain the conflict.
- Ask the user for a decision.