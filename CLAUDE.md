# Manfaa – Project Instructions

## Project Overview
Manfaa is an equipment-rental platform connecting equipment Owners with Tenants.

The repository contains:
- `mobile/` – Flutter application.
- `backend/` – Laravel REST API.
- `docs/` – Project documentation.
- `.claude/skills/` – Shared development skills.

## General Rules
- Follow the existing project structure.
- Keep implementations simple and maintainable.
- Avoid unnecessary abstractions and dependencies.
- Do not invent business requirements.
- Do not modify unrelated features.
- Do not generate screens or widgets unless explicitly requested.
- Explain important changes and list modified files.

## Documentation
Before implementing a feature:
1. Read the relevant documentation in `docs/`.
2. Read the relevant Skill in `.claude/skills/`.
3. Check the corresponding application instructions in `backend/CLAUDE.md` or `mobile/CLAUDE.md`.

## Business Rules
- Each regular user has exactly one account type: Tenant or Owner.
- Account type cannot be changed after registration.
- Registration uses phone number and OTP.
- KYC approval is required before using rental services.
- Rental becomes Active only after documented pickup.
- Backend is the source of truth for business rules and application states.
- Manfaa includes online payments and financial settlements.

## Development Principles
- Validate all critical operations on the backend.
- Never trust client-provided financial values or payment status.
- Protect user data and financial operations.
- Preserve important historical records.
- Handle errors consistently.
- Test changes before considering them complete.

## Payment
For payment, refunds, payouts, commissions, and settlements, follow:

`.claude/skills/payment/SKILL.md`

Never assume unapproved financial rules or unsupported provider capabilities.

## Git
- Do not commit or push unless explicitly requested.
- Do not switch branches or overwrite user changes without permission.
- Keep changes focused on the requested task.