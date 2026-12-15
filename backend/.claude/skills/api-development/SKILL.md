---
name: api-development
description: Use when creating, modifying, documenting, or reviewing Manfaa REST API endpoints, request validation, API Resources, responses, or error handling.
---

# API Development

## Reference
Read:
- `../../docs/api-contract.md`
- `../../docs/business-rules.md`
- `../../docs/system-workflow.md`

## API Principles
- Build RESTful JSON APIs.
- Follow existing route naming conventions.
- Use appropriate HTTP methods.
- Use appropriate HTTP status codes.
- Keep endpoint responsibilities clear.
- Protect private endpoints with authentication and authorization.
- Validate all incoming requests.

## Routes
Organize API routes by feature or responsibility when appropriate.

Use middleware for:
- Authentication.
- Authorization.
- Account-type restrictions.
- Other required access restrictions.

Do not place business logic inside route definitions.

## Controllers
Controllers should:
- Receive HTTP requests.
- Coordinate the required application operation.
- Return appropriate responses.

Avoid:
- Large controller methods.
- Duplicated validation logic.
- Complex database workflows inside Controllers.
- Trusting client-provided business states.

## Validation
- Use Form Request classes when appropriate.
- Validate required fields.
- Validate data types and formats.
- Validate file types and sizes.
- Validate resource existence.
- Apply authorization checks.
- Return clear field-level validation errors.

## Responses
Use consistent JSON response structures.

Success responses should clearly communicate:
- Success status.
- Relevant message.
- Returned data.

Error responses should communicate:
- Error status.
- Appropriate message.
- Validation details when applicable.

Never expose:
- Stack traces.
- SQL queries.
- Internal exception details.
- Sensitive user information.

## HTTP Status Codes
- 200: Successful request.
- 201: Resource created.
- 204: Successful request without response content.
- 400: Invalid request.
- 401: Unauthenticated.
- 403: Unauthorized action.
- 404: Resource not found.
- 422: Validation failure.
- 500: Internal server error.

## File Uploads
For identity verification, pickup, and return documentation:
- Validate file types and sizes.
- Store files using Laravel Storage.
- Use private storage for sensitive documents.
- Apply access control before serving private files.
- Do not trust file names supplied by clients.

## Business Workflow APIs
The backend must validate all critical transitions.

Examples:
- Accepting a request must not activate a rental.
- Confirmed pickup activates a rental.
- Approved extensions update the deadline.
- Confirmed return completes the rental.

Never accept authoritative rental status or ownership information directly from the client.

## API Contract
When adding or modifying endpoints:
1. Identify the affected API feature.
2. Define the endpoint and HTTP method.
3. Define request fields.
4. Define validation rules.
5. Define authorization requirements.
6. Define success and error responses.
7. Update `../../docs/api-contract.md` after the contract is finalized.

Avoid inventing undocumented API behavior.

## Completion
Test endpoint behavior, validation, authentication, authorization, and error responses.