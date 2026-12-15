---
name: feature-architecture
description: Use when creating, modifying, or reviewing feature structure and architectural responsibilities in the Manfaa Flutter application.
---

# Feature Architecture

## Architecture
Manfaa follows Feature-First Clean Architecture.

Each feature should separate responsibilities into:

- Presentation
- Domain
- Data

## Presentation
Responsible for:
- Screens and Widgets.
- Cubits and States.
- User interaction.
- Displaying application data.

Presentation must not directly access API services or database implementations.

## Domain
Responsible for:
- Entities.
- Repository contracts.
- Use Cases.
- Business operations required by the feature.

Domain must remain independent of Flutter UI and external data sources.

## Data
Responsible for:
- Models.
- Remote Data Sources.
- Repository implementations.
- API communication and data mapping.

Data implements the repository contracts defined by Domain.

## Dependencies
Follow this dependency direction:

Presentation → Domain ← Data

Do not allow Domain to depend on Presentation or Data implementations.

## Feature Organization
Follow the existing project structure.

A feature may contain:

```text
feature_name/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
│
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
│
└── presentation/
    ├── cubit/
    ├── screens/
    └── widgets/
```

Create only the directories and files required by the feature.

## Rules
- Keep features independent where possible.
- Share genuinely reusable components through core.
- Do not duplicate shared functionality.
- Do not create unnecessary Use Cases.
- Do not introduce additional architectural layers without approval.
- Keep implementation consistent with existing features.

## Before Changes
Inspect neighboring features and follow their established conventions.

## Completion
Verify dependency direction and ensure each class has a clear responsibility.