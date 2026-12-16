# Business Rules Skill

## Purpose
Apply Manfaa's approved business rules consistently across the mobile application and backend.

Before implementing a feature that affects business behavior, review:
- `docs/business-rules.md`
- `docs/project-overview.md`

## Account Rules
- Each user has exactly one account type: Tenant or Owner.
- A user cannot switch account type after registration.
- Admin is a separate authorized role.
- Authentication uses phone number and OTP verification.

## Identity Verification
- Tenant and Owner must complete identity verification before using rental services.
- Verification requires National ID front, National ID back, and selfie.
- Profile photo is separate from identity verification.
- Admin reviews verification submissions.
- Rejected submissions can be corrected and resubmitted.
- Preserve verification history.

## Equipment and Listings
- Equipment and Listing are separate concepts.
- An Equipment record represents the physical equipment.
- A Listing represents the published rental offer.
- Follow the established ownership and availability rules.

## Rental Rules
- Rental Request and Rental are separate entities.
- Owner acceptance does not activate a rental.
- A rental becomes active only after documented and confirmed pickup.
- Authorized Admin documents pickup and return with photos.
- Rental deadlines and statuses must be controlled by the backend.

## Extensions and Delays
- Tenant can request a rental extension.
- Owner approves or rejects the request.
- The deadline changes only after approval.
- Overdue notifications do not automatically mean a financial deduction.
- Delayed returns may require an escalation or complaint workflow.

## Payments and Settlement
- Manfaa includes online payments and financial settlement.
- Follow `.claude/skills/payment/SKILL.md` for payment implementation.
- Backend is the source of truth for all financial calculations and statuses.
- Do not invent commission, deposit, cancellation, damage, or late-return rules.
- Unconfirmed financial assumptions must remain configurable and subject to approval.

## General Rules
- Never bypass authorization or identity verification requirements.
- Never trust client-submitted rental, payment, or financial statuses.
- Keep business rules consistent between mobile and backend.
- Do not introduce a new business rule without confirming its impact on existing workflows.