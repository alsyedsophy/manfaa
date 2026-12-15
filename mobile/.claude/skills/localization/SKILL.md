---
name: localization
description: Use when implementing, modifying, or reviewing translations, locale management, RTL/LTR layouts, or language switching in Manfaa.
---

# Localization

## Technology
Use Easy Localization.

Supported languages:
- English
- Arabic

## Localization Structure
Follow the existing localization directory and JSON translation files.

Keep translation keys organized and consistent.

## Translation Rules
- Do not hardcode user-facing text in Widgets.
- Use translation keys for visible application text.
- Keep Arabic and English translation files synchronized.
- Use meaningful and descriptive keys.
- Avoid duplicate translation keys.
- Do not use entire sentences as keys unless the existing convention requires it.

## RTL / LTR
- Arabic uses RTL.
- English uses LTR.
- Use Directionality-aware Flutter layouts.
- Avoid hardcoded left and right positioning when directional alternatives exist.
- Check alignment, padding, icons, and navigation behavior in both directions.

## Locale Management
- Follow the existing Locale Cubit implementation.
- Persist the selected language using the existing storage mechanism.
- Restore the saved language when the application starts.
- Avoid unnecessary application-wide rebuilds.

## Formatting
Use locale-aware formatting for:
- Dates.
- Numbers.
- Currency when applicable.

Do not assume a currency format without checking project requirements.

## Rules
- Do not add another localization package.
- Do not replace Easy Localization.
- Do not modify existing translation conventions without approval.
- Ensure new user-facing text has both Arabic and English translations.

## Completion
Verify:
- English translations.
- Arabic translations.
- RTL layout.
- LTR layout.
- Language switching.
- Persisted language after restart.