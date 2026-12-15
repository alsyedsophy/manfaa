# Manfaa Mobile Instructions

## Project
Manfaa is an equipment rental platform.

Mobile application location: `mobile/manfaa_app`

## Technology Stack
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
- Organize code by features.
- Separate Presentation, Domain, and Data responsibilities.
- Keep business logic outside Widgets.
- Follow existing project conventions.
- Avoid unnecessary abstractions and overengineering.

## Design
- Follow the existing Manfaa Figma design.
- Preserve the turquoise and white visual identity.
- Support responsive layouts.
- Support Arabic and English.
- Support RTL and LTR.

## Backend Integration
- Laravel REST API is the backend.
- Use Dio for HTTP communication.
- Follow the documented API contract.
- Do not implement authoritative business rules in Flutter.
- Handle loading, success, empty, and error states.

## Important References
Consult relevant files in:
- `../docs/project-overview.md`
- `../docs/business-rules.md`
- `../docs/system-workflow.md`
- `../docs/api-contract.md`

## Development Rules
- Inspect existing code before modifying it.
- Reuse existing Widgets and utilities.
- Do not create Screens or Widgets unless requested.
- Do not add packages without a clear reason.
- Avoid unrelated changes.
- Test modified functionality.

## Skills
Use the relevant Mobile Skills in:

`.claude/skills/`

Also follow the shared project instructions and Skills defined at the repository root.