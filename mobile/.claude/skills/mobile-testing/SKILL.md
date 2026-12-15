---
name: mobile-testing
description: Use when creating, running, debugging, or reviewing tests for Manfaa Flutter features, Cubits, Widgets, and API integration.
---

# Mobile Testing

## Testing Principles
Use Flutter's existing testing setup.

Prefer:
- Unit Tests for isolated logic.
- Cubit Tests for state transitions.
- Widget Tests for UI behavior.
- Integration Tests for complete workflows when appropriate.

## Before Testing
1. Inspect existing tests.
2. Understand the feature behavior.
3. Identify expected states.
4. Identify external dependencies.
5. Follow existing testing conventions.

## Cubit Tests
Verify:
- Initial state.
- Loading state.
- Success state.
- Error state.
- Repeated actions.
- Correct Use Case interaction.

## Widget Tests
Verify:
- Widget rendering.
- User interactions.
- State-dependent UI.
- Loading indicators.
- Empty states.
- Error messages.
- Responsive behavior when relevant.

## API Integration Tests
Verify:
- Request construction.
- Response parsing.
- Authentication headers.
- Error mapping.
- Connection failures.
- Validation errors.

Mock external dependencies where appropriate.

## Localization Tests
Verify:
- Arabic text.
- English text.
- RTL behavior.
- LTR behavior.
- Language switching.

## Business Workflow Tests
Test the mobile application's behavior against backend responses.

Examples:
- Unverified users cannot proceed with restricted rental operations.
- Tenant and Owner actions are displayed according to permissions.
- Accepted rental requests are not displayed as active rentals before pickup confirmation.
- Extension requests reflect their approval status.
- Return completion follows backend confirmation.

Do not reproduce authoritative business logic inside Flutter tests as if the mobile application controls it.

## Debugging
When a test fails:
1. Identify the failing test.
2. Understand the expected behavior.
3. Inspect the related implementation.
4. Find the actual cause.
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
- Remaining untested behavior.