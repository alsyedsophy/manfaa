---
name: api-integration
description: Use when connecting Flutter features to the Manfaa Laravel REST API using Dio, including requests, responses, authentication, file uploads, and error handling.
---

# API Integration

## Technology
- Dio
- Laravel REST API
- JSON

## Reference
Read:
- `../docs/api-contract.md`
- `../docs/business-rules.md`

## API Communication
- Use the existing Dio client.
- Follow the configured base URL.
- Keep HTTP communication inside the Data layer.
- Use Remote Data Sources for API requests.
- Avoid direct API calls from Widgets or Cubits.

## Requests
- Use the correct HTTP method.
- Follow documented endpoint paths.
- Send the expected request payload.
- Handle query parameters correctly.
- Set appropriate headers.
- Avoid sending unnecessary data.

## Responses
- Parse JSON into appropriate Models.
- Map Models into Domain Entities.
- Handle missing or nullable fields safely.
- Do not expose raw API response structures throughout the application.

## Authentication
- Attach Sanctum tokens through the existing authentication mechanism.
- Handle unauthenticated responses appropriately.
- Follow existing token storage and logout behavior.
- Never hardcode credentials or tokens.

## File Uploads
Use Dio FormData and MultipartFile when required.

Validate files before uploading when possible.

Support the required workflows:
- Identity verification documents.
- Pickup documentation.
- Return documentation.

Do not expose private document URLs without authorization.

## Error Handling
Handle:
- Connection failures.
- Connection timeouts.
- Server errors.
- Validation errors.
- Unauthenticated responses.
- Unauthorized responses.
- Unexpected response formats.

Map errors into the application's existing exception and failure structure.

## Important Rules
- Laravel is the source of truth for business rules.
- Do not independently determine authoritative rental status.
- Do not trust client-side prices, permissions, or ownership.
- Do not invent API endpoints or payloads.
- If an endpoint is missing from the contract, identify the missing contract information before integration.

## Completion
Verify:
- Request format.
- Response parsing.
- Authentication.
- Error handling.
- Loading behavior.
- Network failure behavior.