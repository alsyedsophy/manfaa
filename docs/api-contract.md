# Manfaa — API Contract

## General
- Backend exposes a REST API.
- API responses use JSON.
- Authentication uses Laravel Sanctum.
- Protected endpoints require valid authentication.
- Authorization must verify the user's account type and permissions.
- Validation and business rules are enforced by the backend.

## API Responsibilities

### Authentication
- Phone registration.
- OTP verification.
- Login.
- Logout.
- Authenticated user information.

### Identity Verification
- Submit identity documents.
- Retrieve verification status.
- Resubmit rejected verification.
- Admin review and decision.

### Profiles
- Retrieve profile.
- Update permitted profile fields.

### Equipment and Listings
- Create and manage equipment.
- Create and manage rental listings.
- Browse and retrieve listings.

### Rental Requests
- Submit rental request.
- Retrieve requests.
- Owner acceptance or rejection.

### Rentals
- Retrieve rental details.
- Track rental status.
- Request extensions.
- Approve or reject extensions.

### Pickup and Return
- Record pickup evidence.
- Confirm pickup.
- Record return evidence.
- Confirm return.

### Notifications and Complaints
- Retrieve notifications.
- Mark notifications as read.
- Submit or manage complaints according to authorization.

## Response Expectations
- Use consistent success and error response structures.
- Return appropriate HTTP status codes.
- Return field-level validation errors.
- Never expose internal exception details in production responses.

## Contract Maintenance
Endpoint paths, request payloads, response schemas, and status codes should be documented here as they are implemented and reviewed.

Do not invent endpoint details before implementation decisions are finalized.