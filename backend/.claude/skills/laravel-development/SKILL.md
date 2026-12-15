---
name: laravel-development
description: Use when creating, modifying, debugging, or reviewing Laravel backend code in the Manfaa project.
---

# Laravel Development

## Environment
- Laravel 13
- PHP 8.3
- MySQL / MariaDB
- Laravel Sanctum
- REST API

## Before Implementation
1. Inspect the existing Laravel project structure.
2. Read the relevant project documentation.
3. Understand the existing implementation before creating new files.
4. Identify affected modules and dependencies.
5. Follow the established architecture.

## Architecture Principles
- Use a modular organization based on business features.
- Keep responsibilities separated.
- Keep Controllers focused on HTTP responsibilities.
- Keep business logic outside Controllers.
- Use Form Requests for validation when appropriate.
- Use API Resources for structured responses when appropriate.
- Use Eloquent relationships properly.
- Use Services or Actions when they provide a clear responsibility.
- Avoid unnecessary interfaces, repositories, abstractions, and layers.

## Code Quality
- Follow Laravel conventions.
- Use descriptive class and method names.
- Keep methods focused.
- Avoid duplicated business logic.
- Handle exceptions appropriately.
- Use dependency injection.
- Avoid unnecessary packages.

## Security
- Validate all incoming data.
- Never trust client-provided permissions or resource ownership.
- Protect sensitive information.
- Prevent mass-assignment vulnerabilities.
- Avoid exposing internal exceptions.

## Implementation Rules
- Inspect existing files before modifying them.
- Do not replace working implementations without a reason.
- Do not modify unrelated modules.
- Do not introduce architectural changes without approval.
- Explain significant changes before implementation.

## Completion
- Review modified files.
- Check code consistency.
- Run relevant tests.
- Report changes and test results.