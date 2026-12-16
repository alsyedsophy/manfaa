# Manfaa Mobile Instructions

## Technology
- Flutter
- Dart
- Feature-First Clean Architecture
- Cubit / Bloc
- GetIt
- GoRouter
- Dio
- Easy Localization
- Flutter ScreenUtil

## Architecture
Organize the application by features.

Each feature should follow the existing separation:
- Presentation
- Domain
- Data

Keep shared application functionality inside `core/`.

Avoid unnecessary layers, abstractions, and dependencies.

## Development Rules
- Use Cubit for feature state management.
- Use GetIt for dependency injection.
- Use GoRouter for navigation.
- Use Dio for API communication.
- Follow existing naming and folder conventions.
- Reuse existing shared components.
- Do not duplicate business logic from the backend.
- Do not generate screens or widgets unless explicitly requested.

## UI & Localization
- Maintain Manfaa's turquoise and white visual identity.
- Use light backgrounds and rounded cards.
- Support Arabic and English.
- Support RTL and LTR layouts.
- Use Easy Localization for translations.
- Use ScreenUtil for responsive sizing.

## API Integration
- Communicate with Laravel through REST APIs.
- Keep API communication inside the Data layer.
- Handle loading, success, empty, and error states.
- Do not assume an API response structure before checking its contract.
- Handle authentication and authorization failures appropriately.

## Authentication & Permissions
The application must respect:
- Authentication status.
- Phone verification status.
- Account type: Tenant or Owner.
- KYC verification status.
- Backend authorization responses.

A user cannot switch account type.

## Payments
- Follow the backend payment workflow.
- The mobile app initiates the payment experience and displays its status.
- Never calculate authoritative rental prices, commissions, deposits, or deductions.
- Never confirm payment success independently.
- Payment confirmation comes from the backend.

For payment-related development, consult:

`../.claude/skills/payment/SKILL.md`

## Testing
- Test Cubits and important state transitions.
- Test repositories and API integration.
- Test localization and RTL/LTR behavior.
- Handle network errors and unexpected responses.

## Important
Do not invent backend behavior or business rules. Consult the project documentation and relevant Skills before implementation.