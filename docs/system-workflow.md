# System Workflow

## 1. Registration & Verification
1. User registers using phone number and OTP.
2. User receives one account type: Tenant or Owner.
3. User submits KYC documents.
4. Admin approves or rejects the verification.

## 2. Listing
1. Owner adds equipment.
2. Owner creates a rental Listing.
3. Listing becomes available after required validation.

## 3. Rental & Payment
1. Tenant submits a Rental Request.
2. Owner accepts or rejects the request.
3. After agreement, the backend prepares the payment.
4. Tenant pays rental fees and security deposit.
5. Backend verifies payment through the provider.
6. Rental proceeds to pickup after successful payment.

## 4. Pickup & Rental
1. Authorized Admin documents equipment pickup with photos.
2. Rental becomes Active after pickup confirmation.
3. Tenant uses the equipment during the rental period.

## 5. Extension & Return
1. Tenant may request an extension.
2. Owner approves or rejects it.
3. Admin documents equipment return with photos.
4. Return is reviewed and any damage or delay is handled.

## 6. Settlement
1. Backend calculates the final financial settlement.
2. Platform commission and approved deductions are applied.
3. Owner payout and Tenant refund are processed as applicable.
4. Disputes suspend settlement until Admin resolution.

## 7. Cancellation & Delays
- Cancellation follows the applicable cancellation policy.
- Overdue rentals trigger reminders and escalation.
- Financial deductions must follow approved business rules.

## Important
- Rental completion and financial settlement are separate states.
- Payment, refund, payout, and failure-handling details belong to `.claude/skills/payment/SKILL.md`.