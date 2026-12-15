---
name: flutter-development
description: Use when creating, modifying, debugging, or reviewing Flutter and Dart code in the Manfaa mobile application.
---

# Flutter Development

## Technology
- Flutter
- Dart
- Flutter ScreenUtil
- Material Design

## Before Implementation
1. Inspect the existing Flutter project.
2. Understand the relevant feature.
3. Check existing shared Widgets and utilities.
4. Follow the current project conventions.
5. Consult the relevant documentation.

## Development Principles
- Write readable and maintainable Dart code.
- Use null safety.
- Prefer small and focused Widgets.
- Use const constructors whenever possible.
- Avoid duplicated code.
- Keep Widgets focused on presentation.
- Avoid unnecessary packages and abstractions.

## UI Development
- Follow the existing Manfaa Figma design.
- Preserve the turquoise and white visual identity.
- Reuse existing design tokens and shared Widgets.
- Support different screen sizes.
- Use Flutter ScreenUtil consistently with the existing project setup.
- Handle loading, empty, error, and success states.

## Theme
- Use the existing AppTheme and AppColors.
- Do not introduce arbitrary colors.
- Respect light and dark theme support if implemented.
- Avoid hardcoded styling values when design tokens already exist.

## Navigation
- Use GoRouter.
- Follow existing route definitions.
- Avoid direct navigation patterns that conflict with the router.

## Development Rules
- Do not create Screens or Widgets unless requested.
- Do not redesign existing interfaces without approval.
- Do not add packages without a clear reason.
- Do not modify unrelated features.
- Inspect existing implementations before creating replacements.

## Completion
- Review modified code.
- Check responsive behavior.
- Run formatting and analysis.
- Report modified files and test results.