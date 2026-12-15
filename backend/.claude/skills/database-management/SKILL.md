---
name: database-management
description: Use when designing or modifying database tables, migrations, Eloquent models, relationships, indexes, or database queries in Manfaa.
---

# Database Management

## Reference
Before database work, read:
- `../../docs/database-design.md`
- `../../docs/business-rules.md`
- `../../docs/system-workflow.md`

## Database Principles
- Use MySQL / MariaDB.
- Use Laravel migrations for schema changes.
- Use Eloquent Models for database entities.
- Define relationships explicitly.
- Use foreign keys where appropriate.
- Add indexes based on actual query requirements.
- Use appropriate column types and constraints.
- Avoid unnecessary columns and duplicated data.

## Migrations
- Each migration should have a clear responsibility.
- Use descriptive migration names.
- Support rollback through the `down()` method.
- Do not modify previously executed migrations casually.
- Create new migrations for subsequent changes.
- Avoid destructive database operations without explicit approval.
- Explain potential data loss before executing destructive changes.

## Models
- Define fillable or guarded attributes carefully.
- Define relationships using appropriate Eloquent methods.
- Use casts for dates, booleans, arrays, and other required types.
- Avoid putting complex business workflows inside Models.
- Protect sensitive attributes from serialization.

## Data Integrity
Pay special attention to:
- User ownership.
- Account types.
- Identity verification history.
- Equipment and Listing separation.
- Rental Request and Rental separation.
- Pickup and Return documentation.
- Extension approval history.
- Rental status consistency.

## Transactions
Use database transactions when multiple related operations must succeed or fail together.

Examples:
- Creating related records.
- Approving an extension and updating its rental deadline.
- Confirming pickup and activating a rental.
- Confirming return and completing a rental.

## Query Performance
- Avoid N+1 queries.
- Use eager loading when appropriate.
- Select only required columns.
- Add pagination to large collections.
- Avoid unnecessary database queries.

## Completion
1. Review migrations and relationships.
2. Check foreign keys and constraints.
3. Verify rollback behavior when applicable.
4. Run relevant migration and test commands.
5. Explain the database changes.