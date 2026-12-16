# Business Rules

## 1. Accounts
- Each user has exactly one account type: `Tenant` or `Owner`.
- Account type cannot be changed after registration.
- Admin accounts are managed separately.
- Registration uses phone number and OTP verification.

## 2. Identity Verification (KYC)
- KYC is mandatory for both Tenants and Owners before using rental services.
- Required documents: national ID front/back and selfie.
- Admin reviews and approves or rejects submissions.
- Rejected users can correct and resubmit their documents.

## 3. Equipment & Listings
- Equipment represents the physical asset.
- Listing represents the equipment offered for rent.
- Each listing belongs to an Owner.

## 4. Rental Lifecycle
- A Rental Request is separate from a Rental.
- Owner acceptance does not activate the rental.
- Rental starts only after documented and confirmed pickup.
- Authorized Admin documents pickup and return with photos.

## 5. Extensions & Late Returns
- Tenant can request a rental extension.
- Owner approves or rejects the request.
- Rental deadline changes only after approval.
- Overdue rentals trigger notifications and escalation procedures.

## 6. Payments & Settlement
- Manfaa uses an online payment and settlement flow inspired by Khamsat and Mostaql.
- Tenant pays rental fees and security deposit through the payment provider.
- Backend calculates and verifies all financial amounts.
- Payment is confirmed only after verified provider notification.
- Platform commission, owner payout, deposit refund, and deductions are handled through separate financial records.
- Disputes can suspend settlement until Admin resolution.
- Financial records must be immutable and protected against duplicate operations.

> Rates, cancellation deductions, damage deductions, late penalties, and provider capabilities remain subject to confirmation. See the Payment Skill.

## 7. General
- Backend is the source of truth for business rules and application states.
- Never trust financial values or critical statuses sent by the mobile app.
- Preserve rental and financial history.