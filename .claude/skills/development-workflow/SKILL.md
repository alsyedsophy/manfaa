# Development Workflow Skill

## Purpose
Provide a consistent development process across Manfaa's Flutter mobile application and Laravel backend.

## Before Starting
1. Understand the requested feature.
2. Identify whether it belongs to Mobile, Backend, or both.
3. Review the relevant documentation.
4. Inspect the existing implementation before changing files.
5. Identify dependencies and affected workflows.
6. Avoid unnecessary architecture changes.

## Implementation Rules
- Follow the existing project architecture.
- Keep changes focused on the requested task.
- Reuse existing components and utilities where appropriate.
- Avoid duplicate business logic.
- Do not introduce unnecessary packages, abstractions, or layers.
- Do not change unrelated files.
- Preserve existing naming and coding conventions.

## Backend and Mobile Responsibilities
- Backend owns business rules, validation, authorization, and persistent data.
- Mobile handles presentation, user interaction, and API communication.
- Never duplicate critical business decisions in the mobile application.
- API contracts must remain consistent between both projects.

## Error Handling
- Handle expected failures explicitly.
- Return or display clear and appropriate error messages.
- Do not expose internal exceptions, secrets, or sensitive information.
- Follow the shared and platform-specific Error Handling Skills.

## Testing
- Test the feature's expected behavior.
- Test important edge cases and failure scenarios.
- Verify that existing functionality remains unaffected.
- Add or update tests when appropriate.
- Do not claim tests passed unless they were actually executed.

## Git Workflow
- Use a separate feature branch for independent features.
- Keep commits focused and descriptive.
- Do not overwrite or discard existing user changes.
- Do not merge, push, reset, or delete branches without authorization.
- Inspect Git status before operations that may affect existing work.

## Final Report
After implementation, report:
- What was changed.
- Which files were affected.
- Tests executed and their actual results.
- Any remaining issues or decisions requiring approval.

## Important
Prioritize correctness, simplicity, maintainability, and consistency with the existing project.
Do not expand the scope of a task without a clear reason.