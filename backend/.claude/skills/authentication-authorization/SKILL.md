---
name: authentication-authorization
description: Use when implementing or modifying registration, phone verification, OTP, login, logout, Sanctum tokens, user permissions, account types, or identity verification in Manfaa.
---

# Authentication and Authorization

## Reference
Read:
- `../../docs/business-rules.md`
- `../../docs/system-workflow.md`
- `../../docs/database-design.md`

## Authentication Requirements
Manfaa uses phone-number-based authentication.

The workflow must support:
- Registration using a phone number.
- OTP verification.
- Login.
- Logout.
- Retrieving the authenticated user.
- Sanctum token authentication for API requests.

Use the existing Laravel Sanctum installation.

Do not replace or reinstall Sanctum without a technical reason.

## OTP Requirements
- OTP verification is mandatory.
- OTP generation and verification must happen on the backend.
- Never trust an OTP value supplied by the client without server-side verification.
- Apply expiration and attempt limits.
- Prevent OTP reuse after successful verification.
- Avoid exposing OTP values in production responses or logs.
- Keep the OTP delivery provider replaceable.
- Do not assume a specific SMS provider unless explicitly selected.

## Account Types
Manfaa has two customer account types:
- Tenant
- Owner

Rules:
- Each registered customer has exactly one account type.
- Account type is established during registration.
- Users cannot switch account types after registration.
- Do not allow the mobile application to override account type after registration.
- Admin accounts are managed separately from Tenant and Owner accounts.

## Authorization
- Authentication identifies the user.
- Authorization determines whether the user can perform an action.
- Use policies, gates, or appropriate middleware when needed.
- Verify resource ownership before allowing modifications.
- Never rely on frontend restrictions alone.
- Prevent Tenant users from performing Owner-only operations and vice versa.
- Admin privileges must be explicitly checked.

## Identity Verification (KYC)
Both Tenant and Owner accounts must complete identity verification before accessing rental services.

Required documents:
- National ID front image.
- National ID back image.
- Selfie.

The profile photo is separate from identity verification documents.

Requirements:
- Store verification status.
- Allow authorized Admin review.
- Support approval and rejection.
- Allow correction and resubmission after rejection.
- Preserve verification history.
- Restrict access to sensitive verification documents.
- Do not expose private document storage publicly.

## Rental Access
A user who has not passed the required identity verification must not access restricted rental operations.

The backend must enforce this rule even if the mobile application displays or hides certain screens.

## Security
- Hash passwords if password authentication is used.
- Store tokens securely.
- Never expose OTP secrets or sensitive credentials.
- Protect authentication endpoints against abuse.
- Apply rate limiting where appropriate.
- Revoke the appropriate token during logout.
- Avoid leaking whether sensitive account information exists.

## Completion
Test:
- Registration.
- OTP verification.
- Login and logout.
- Invalid and expired OTP.
- Sanctum-protected endpoints.
- Account-type restrictions.
- Admin permissions.
- Identity verification restrictions.