---
name: error-handling
description: Use when implementing or modifying Laravel API validation, exception handling, HTTP errors, logging, or error responses.
---

# Laravel Error Handling

## Principles

- Use Laravel's exception handling mechanisms.
- Return appropriate HTTP status codes.
- Keep API error responses consistent.
- Avoid exposing internal exceptions in production.

## Validation Errors

- Use Form Requests or Laravel validation.
- Return HTTP 422 for validation failures.
- Include field-level validation messages.
- Keep response structures consistent.

## Authentication and Authorization

- Return 401 for unauthenticated requests.
- Return 403 for authenticated users without permission.
- Return 404 when a requested resource does not exist.

## Business Errors

- Handle invalid business operations explicitly.
- Prevent invalid state transitions.
- Return meaningful error responses.
- Do not use HTTP 500 for expected business failures.

## Unexpected Exceptions

- Use Laravel's centralized exception handling.
- Log unexpected errors.
- Never expose stack traces, SQL queries, or internal details in production.
- Preserve sufficient debugging context.

## Logging

- Use Laravel logging facilities.
- Include relevant context when safe.
- Never log passwords, OTP values, access tokens, or sensitive identity documents.
- Follow the existing logging configuration.

## Completion

Verify:
- HTTP status codes.
- JSON error structure.
- Validation responses.
- Authorization failures.
- Unexpected exception handling.
- Production information exposure.