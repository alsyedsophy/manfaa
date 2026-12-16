# Mobile Payment

## Purpose
Implement the payment experience in Flutter.

## Responsibilities
- Communicate with backend payment APIs.
- Integrate the approved Paymob Flutter SDK.
- Display payment amounts and statuses.
- Handle loading, success, failure, cancellation, and delayed confirmation.

## Implementation Rules
- Never calculate financial amounts locally.
- Never determine payment success from SDK callbacks.
- Always retrieve the confirmed status from the backend.
- Prevent duplicate payment requests.
- Never store provider secret keys in Mobile.
- Follow existing Feature-First architecture and Cubit conventions.
- Support Arabic, English, RTL, and LTR.

## Important
- Backend is the source of truth.
- Read `.claude/skills/payment/SKILL.md` before implementation.
- Do not implement refunds, payouts, or settlement calculations in Flutter.