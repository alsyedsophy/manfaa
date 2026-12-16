# Backend Payment

## Purpose
Implement payment and settlement logic in Laravel.

## Responsibilities
- Create payment transactions through the backend.
- Calculate all financial amounts server-side.
- Verify Paymob notifications securely.
- Manage payment, refund, payout, and settlement statuses.
- Maintain immutable financial records.

## Implementation Rules
- Never trust payment status or amounts received from Mobile.
- Verify payment success through authenticated provider notifications.
- Use database transactions and idempotency.
- Keep Paymob integration separate from business logic.
- Never mark refunds or payouts successful without confirmation.
- Suspend settlement when a rental has an unresolved dispute.
- Apply only approved financial deductions.

## Important
- Do not invent financial policies or Paymob capabilities.
- Read `.claude/skills/payment/SKILL.md` before implementation.
- Verify Paymob APIs and legal requirements before production integration.