# Error Handling Skill

## Purpose
Define common error-handling principles across Manfaa Mobile and Backend.

## General Rules
- Handle expected errors explicitly.
- Never silently ignore failures.
- Never expose stack traces, internal exceptions, secrets, or sensitive data to users.
- Use clear and meaningful error messages.
- Keep error handling consistent across the project.
- Log unexpected failures safely for debugging.

## Error Categories
Recognize and handle:
- Validation errors.
- Authentication errors.
- Authorization errors.
- Resource not found.
- Business rule violations.
- Network and connection failures.
- Database failures.
- External service failures.
- Unexpected internal errors.

## API Error Responses
- Use appropriate HTTP status codes.
- Keep API error responses consistent.
- Return field-level validation errors when applicable.
- Do not expose internal implementation details.
- Avoid returning sensitive information in error messages.

## Important Business Errors
Handle these cases explicitly:
- Invalid account type or unauthorized role.
- Incomplete or rejected identity verification.
- Unavailable equipment or listing.
- Invalid rental state transitions.
- Unauthorized pickup or return documentation.
- Rejected or expired extension requests.
- Failed payment verification.
- Duplicate payment notifications.
- Failed refunds or payouts.
- Disputed rentals and suspended settlements.

## Reliability
- Use database transactions for related operations.
- Make retryable operations safe against duplicate execution.
- Use idempotency where repeated requests could cause duplicate effects.
- Do not mark an operation successful before its required confirmation.
- Preserve financial and workflow records needed for auditing.

## Logging
- Log unexpected errors with sufficient debugging context.
- Never log passwords, OTP codes, access tokens, payment secrets, or full sensitive identity documents.
- Use appropriate log levels.
- Avoid exposing internal logs to mobile clients.

## Platform-Specific Rules
Follow the corresponding platform Skill for implementation details:
- Backend: `backend/.claude/skills/error-handling/SKILL.md`
- Mobile: `mobile/.claude/skills/error-handling/SKILL.md`

## Important
Error handling must protect user data, preserve system consistency, and allow recoverable failures to be handled safely.