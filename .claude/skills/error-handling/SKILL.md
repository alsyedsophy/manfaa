---
name: error-handling
description: Use when implementing, modifying, or reviewing error handling across Manfaa backend and mobile applications.
---

# Manfaa Error Handling

## General Principles

- Handle errors explicitly.
- Never silently ignore unexpected errors.
- Never expose internal implementation details to users.
- Keep error handling consistent across the system.
- Distinguish expected failures from unexpected exceptions.
- Preserve useful debugging information without exposing sensitive data.

## Error Categories

Handle errors according to their nature:

- Validation errors.
- Authentication errors.
- Authorization errors.
- Resource not found.
- Business rule violations.
- Network errors.
- Server errors.
- Unexpected application errors.

## Responsibilities

### Backend
- Validate incoming requests.
- Enforce business rules.
- Return appropriate HTTP status codes.
- Return consistent JSON error responses.
- Log unexpected exceptions safely.

### Mobile
- Handle API and network failures.
- Map technical errors into application failures.
- Display understandable messages.
- Provide appropriate retry behavior when possible.
- Never expose raw technical exceptions to users.

## Important Rules

- Do not treat every error as a generic failure.
- Do not expose stack traces or sensitive information.
- Do not hide errors that require user action.
- Do not retry operations automatically when doing so could create duplicate actions.
- Preserve error context during error mapping.

## Completion

Verify that errors are handled consistently across affected layers.