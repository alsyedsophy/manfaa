# Manfaa – Project Overview

## Project Description
Manfaa is an equipment-rental platform connecting equipment Owners with Tenants through a mobile application.

## Technology Stack

### Mobile
- Flutter / Dart
- Feature-First Clean Architecture
- Cubit / Bloc
- GetIt
- GoRouter
- Dio
- Easy Localization

### Backend
- Laravel REST API
- PHP
- MySQL
- Laravel Sanctum

## User Types
- Tenant: searches for equipment and rents it.
- Owner: manages equipment and rental listings.
- Admin: manages verification, rental documentation, disputes, and administrative operations.

Each regular user has exactly one account type: Tenant or Owner.

## Main Modules
- Authentication
- User Profiles
- Identity Verification (KYC)
- Equipment
- Listings
- Rental Requests
- Rentals
- Pickup & Return
- Extensions
- Payments & Settlements
- Complaints
- Notifications
- Administration

## Architecture
- Mobile and Backend are separate applications in one repository.
- Backend owns business rules, validation, authorization, and financial calculations.
- Mobile communicates with the backend through REST APIs.
- Keep features modular and avoid unnecessary complexity.

## Development References
- `docs/business-rules.md`
- `docs/system-workflow.md`
- `docs/database-design.md`
- `docs/api-contract.md`
- `.claude/skills/`

Read the relevant Skill before implementing a feature.