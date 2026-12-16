# Payment Skill

## Purpose
Guidelines for implementing Manfaa's online payment and financial settlement system.

The payment workflow is inspired by Khamsat and Mostaql.

## Core Workflow
1. Owner accepts the rental request.
2. Backend calculates rental fees and security deposit.
3. Tenant completes payment through the payment provider.
4. Backend verifies payment through an authenticated provider notification.
5. Rental proceeds to pickup.
6. After return, backend calculates settlement.
7. Commission, approved deductions, owner payout, and tenant refund are processed as applicable.

## Responsibilities

**Backend:**
- Calculate all financial amounts.
- Create and track payment transactions.
- Verify provider notifications.
- Manage refunds, payouts, and settlements.
- Maintain financial records.

**Mobile:**
- Initiate the payment experience.
- Display payment and transaction status.
- Never determine or confirm payment success independently.

## Security & Reliability
- Never trust client-reported payment status.
- Verify provider notifications on the server.
- Use idempotency to prevent duplicate operations.
- Protect provider credentials and secrets.
- Use database transactions where appropriate.
- Never mark refunds or payouts successful without confirmation.
- Keep financial records immutable.

## Financial Rules
- Keep rental fees, deposits, commissions, deductions, refunds, and payouts separate.
- Store monetary values as integer minor units (EGP piasters).
- Ledger entries must be append-only.
- Never apply unapproved financial deductions.
- Disputes suspend settlement until Admin resolution.

## Provider
Paymob is the provider referenced in the payment design.

Before implementation, verify its actual support for:
- Payment initiation and verification.
- Webhooks.
- Refunds.
- Owner payouts.
- Fees and settlement requirements.

Never assume that holding or transferring funds is supported without verification.

## Error Handling
Handle payment failures, delayed confirmations, duplicate or invalid webhooks, refund failures, payout failures, and provider downtime.

Failed financial operations must remain recoverable and must never be silently marked as completed.

## Testing
Test successful and failed payments, duplicate webhooks, duplicate financial operations, refunds, payouts, cancellations, disputes, and settlement calculations.

## Important
The following decisions are not final until explicitly approved:
- Commission and deposit percentages.
- Cancellation, damage, and late-return deductions.
- Payment time limits.
- Refund and payout timing.
- Provider fees and retry policies.
- Legal requirements for holding customer funds.

Read `docs/business-rules.md` and `docs/system-workflow.md` before implementing payment features.

Do not invent financial rules or provider capabilities.