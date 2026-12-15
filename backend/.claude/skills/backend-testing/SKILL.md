---
name: backend-testing
description: Use when creating, running, debugging, or reviewing tests for Manfaa Laravel backend functionality and REST APIs.
---

# Backend Testing

## Testing Principles
- Use Laravel's testing tools and the testing framework already configured in the project.
- Follow existing test conventions.
- Prefer Feature Tests for API workflows.
- Use Unit Tests for isolated business logic when appropriate.
- Keep tests independent and repeatable.

## Before Testing
1. Inspect existing tests.
2. Understand the feature being tested.
3. Identify expected behavior from project documentation.
4. Identify authentication and authorization requirements.
5. Prepare the required test data.

## Authentication Tests
Test:
- Registration.
- Phone number validation.
- OTP verification.
- Invalid OTP.
- Expired OTP.
- Login.
- Logout.
- Sanctum authentication.
- Unauthenticated requests.

## Authorization Tests
Test:
- Tenant-only operations.
- Owner-only operations.
- Admin-only operations.
- Resource ownership.
- Unauthorized account types.
- Unverified users attempting restricted operations.

## Database Tests
Test:
- Record creation.
- Record updates.
- Relationships.
- Foreign key constraints.
- Unique constraints.
- Transaction rollback when applicable.
- Data integrity.

Use database refresh strategies appropriate for the test environment.

Never run destructive tests against production data.

## Rental Workflow Tests
Verify:
- A Tenant can submit a rental request.
- An Owner can accept or reject an authorized request.
- Accepting a request does not activate a rental.
- Pickup confirmation activates the rental.
- Pickup documentation requires the appropriate evidence.
- Extensions require Owner approval.
- Rejected extensions do not change the deadline.
- Approved extensions update the deadline.
- Return confirmation completes the rental.
- Unauthorized state transitions are rejected.

## Identity Verification Tests
Verify:
- Both account types require identity verification.
- Required documents are validated.
- Admin review permissions are enforced.
- Rejected submissions can be resubmitted.
- Verification history is preserved.
- Unverified users cannot access restricted rental operations.

## API Tests
Verify:
- HTTP status codes.
- JSON response structure.
- Validation errors.
- Authentication middleware.
- Authorization behavior.
- File upload validation.
- Pagination where applicable.

## Debugging
When a test fails:
1. Identify the failing test.
2. Understand the expected result.
3. Inspect the relevant implementation.
4. Identify the actual cause.
5. Make the smallest appropriate correction.
6. Run the failed test again.
7. Run related tests to detect regressions.

Do not modify tests simply to hide incorrect application behavior.

## Completion Report
Report:
- Tests executed.
- Tests passed.
- Tests failed.
- Important issues discovered.
- Any remaining untested behavior.