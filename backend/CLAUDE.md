# Manfaa Backend Instructions

## Project
Manfaa is an equipment rental platform.

Backend location: `backend/manfaa_api`

## Technology Stack
- PHP 8.3
- Laravel 13
- MySQL / MariaDB
- Laravel Sanctum
- REST API
- JSON responses

## Architecture
- Use a modular and maintainable Laravel architecture.
- Keep responsibilities separated.
- Follow existing project conventions.
- Avoid unnecessary abstractions and overengineering.
- Keep business logic out of Controllers.

## Important References
Before implementation, consult the relevant files:

- `../docs/project-overview.md`
- `../docs/business-rules.md`
- `../docs/system-workflow.md`
- `../docs/database-design.md`
- `../docs/api-contract.md`

## Backend Rules
- Laravel is the source of truth for business logic.
- Validate all incoming requests.
- Enforce authentication and authorization on protected endpoints.
- Never trust client-provided rental states or prices.
- Use database transactions when operations require atomicity.
- Protect sensitive user and identity-verification data.
- Return consistent JSON responses.
- Do not expose internal exceptions in production.

## Development
- Inspect existing code before modifying it.
- Reuse existing implementations where appropriate.
- Avoid unrelated changes.
- Explain database changes before implementing them.
- Test changes before considering a task complete.
- Work incrementally and report modified files and test results.

## Skills
Use the relevant Backend Skills in:

`.claude/skills/`

Also follow the shared project instructions and Skills defined at the repository root.