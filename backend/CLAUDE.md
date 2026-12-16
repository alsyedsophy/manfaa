# Manfaa Backend Instructions

## Technology
- Laravel 13
- PHP 8.3
- MySQL / MariaDB
- Laravel Sanctum
- RESTful JSON API

## Architecture
Use a manually organized Modular Monolith.

Main application areas:
- Auth
- Identity Verification
- Profile
- Equipment
- Listings
- Rental Requests
- Rentals
- Payments
- Complaints
- Notifications
- Admin

Avoid:
- Unnecessary repository patterns.
- Generic base controllers.
- Excessive service layers.
- Unnecessary packages.
- `nwidart/laravel-modules`.

## Development Rules
- Keep Controllers focused on HTTP handling.
- Use Form Requests for validation.
- Use Policies or middleware for authorization.
- Use Services when business logic genuinely requires them.
- Use database transactions for operations requiring atomicity.
- Use API Resources for consistent responses.
- Keep business logic out of Controllers.
- Follow Laravel conventions unless there is a clear reason not to.

## Security
- Use Sanctum for API authentication.
- Enforce account type and KYC authorization on the backend.
- Validate uploaded files.
- Protect identity documents.
- Never expose sensitive information.
- Never trust values or statuses received from Flutter.

## Payments
- Backend controls all financial calculations.
- Verify payment provider notifications server-side.
- Prevent duplicate payment, refund, and payout operations.
- Keep financial records immutable.
- Do not mark financial operations successful without provider confirmation.
- Follow the shared Payment Skill:

`../.claude/skills/payment/SKILL.md`

## Documentation
Consult the relevant project documentation:

- `../docs/project-overview.md`
- `../docs/business-rules.md`
- `../docs/system-workflow.md`
- `../docs/database-design.md`
- `../docs/api-contract.md`

Read the relevant Skill under `backend/.claude/skills/` before implementing a feature.

## Testing
- Write tests for important business rules.
- Test authorization and validation.
- Test critical workflows.
- Test financial operations and duplicate requests.
- Run relevant tests after modifications.

## Important
Do not introduce new business rules, database structures, API contracts, or dependencies without a clear requirement.