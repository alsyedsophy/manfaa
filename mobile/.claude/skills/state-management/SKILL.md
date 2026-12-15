---
name: state-management
description: Use when implementing, modifying, debugging, or testing Cubits, Blocs, and state management in Manfaa.
---

# State Management

## Technology
Use flutter_bloc with Cubit as the default state management approach.

Use Bloc only when event-based processing provides a clear benefit.

## Cubit Responsibilities
Cubits are responsible for:
- Managing feature state.
- Coordinating Use Cases.
- Handling loading, success, and error states.
- Responding to user actions.
- Emitting state changes.

Cubits must not directly access Dio or Remote Data Sources.

## States
Use clear and predictable states.

A feature may require:
- Initial
- Loading
- Success
- Error
- Empty

Use the existing state conventions when available.

Avoid creating excessive states without a real requirement.

## Error Handling
- Handle expected failures.
- Convert application failures into appropriate UI states.
- Avoid exposing internal exceptions directly to the UI.
- Prevent duplicate submissions when necessary.

## Dependency Injection
- Register Cubits through the existing GetIt configuration.
- Follow the project's existing lifecycle and disposal conventions.
- Avoid creating dependencies manually inside Widgets.

## UI Integration
- Use BlocProvider and BlocBuilder appropriately.
- Use BlocListener for side effects.
- Avoid unnecessary rebuilds.
- Keep Widgets focused on displaying state.

## Rules
- Do not put business logic inside Cubits when it belongs in Domain Use Cases.
- Do not access repositories through global instances.
- Avoid duplicated state management logic.
- Handle asynchronous operations safely.
- Prevent multiple submissions where the operation requires a loading guard.

## Completion
Verify:
- Initial state.
- Loading behavior.
- Success behavior.
- Error behavior.
- Repeated actions.
- Resource disposal where applicable.