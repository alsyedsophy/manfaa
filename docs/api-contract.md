# API Contract

## General Rules

- Backend exposes a RESTful JSON API.
- Authentication uses Laravel Sanctum.
- Protected endpoints require authentication.
- Every endpoint must validate its input.
- Authorization must be checked on the backend.
- Responses must use consistent JSON structures.
- Never trust client-provided prices, payment status, or rental status.

## Main API Modules

| Module | Responsibility |
|---|---|
| Authentication | Registration, OTP, login, logout |
| Profile | User information |
| Identity Verification | KYC submission and status |
| Equipment | Equipment management |
| Listings | Rental offers |
| Rental Requests | Creating and managing requests |
| Rentals | Rental lifecycle |
| Pickup & Return | Documentation and confirmation |
| Extensions | Extension requests and decisions |
| Payments | Payment initiation and verification |
| Settlements | Financial calculations and settlement |
| Refunds & Payouts | Financial transfers |
| Complaints | Disputes and escalations |
| Notifications | User notifications |
| Admin | Administrative operations |

## API Design Rules

- Keep business logic outside Controllers.
- Use Form Requests or equivalent validation.
- Apply policies or middleware for authorization.
- Use database transactions for operations that require atomicity.
- Return appropriate HTTP status codes.
- Protect sensitive information.
- Make payment and webhook operations idempotent.

## Documentation Requirements

When implementing an endpoint, document:
- HTTP method and route.
- Authentication requirements.
- Required permissions.
- Request parameters and validation.
- Success response.
- Possible error responses.

> Do not invent routes or payload structures before the relevant feature is designed.