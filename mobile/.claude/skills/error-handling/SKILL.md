---
name: error-handling
description: Use when implementing or modifying error handling, Dio exceptions, application exceptions, failures, or user-facing error states in Manfaa Flutter.
---

# Flutter Error Handling

## Principles

- Centralize error handling where appropriate.
- Use the existing Dio client and interceptors.
- Separate technical exceptions from application failures.
- Never expose raw exceptions to the UI.
- Preserve useful error information.

## Error Layers

### Data Layer
Responsible for:
- Catching Dio exceptions.
- Handling unexpected response formats.
- Mapping API errors into application exceptions.
- Handling serialization failures.

### Domain Layer
Responsible for:
- Representing application failures.
- Keeping failures independent of Flutter and Dio.
- Defining meaningful failure types when required.

### Presentation Layer
Responsible for:
- Converting failures into UI states.
- Displaying understandable messages.
- Providing retry actions when appropriate.
- Preventing duplicate submissions.

## Dio Errors

Handle:
- Connection timeout.
- Send timeout.
- Receive timeout.
- Connection errors.
- Bad responses.
- Cancelled requests.
- Unknown errors.

## API Error Mapping

Map backend responses into meaningful application failures.

Examples:
- 401 → Unauthenticated.
- 403 → Permission denied.
- 404 → Resource not found.
- 422 → Validation failure.
- 500 → Server error.

Handle business-specific error responses without assuming every failure belongs to one category.

## UI Behavior

- Display localized error messages.
- Preserve user input when possible.
- Provide retry actions when safe.
- Avoid showing technical details.
- Distinguish empty data from failed requests.
- Do not display success messages when an operation fails.

## Security

Never expose:
- Access tokens.
- OTP values.
- Stack traces.
- Internal server details.
- Private document URLs.

## Completion

Verify:
- Network failures.
- Validation errors.
- Authentication expiration.
- Server failures.
- User-friendly messages.
- Arabic and English error messages.