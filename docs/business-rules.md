# Manfaa — Business Rules

## Accounts
- Users register using their phone number.
- OTP verification is mandatory.
- Each user has one account type: Tenant or Owner.
- Users cannot switch account types after registration.
- Admin accounts are managed separately.

## Identity Verification
- Identity verification is mandatory for both Tenants and Owners.
- Required documents:
  - National ID front image.
  - National ID back image.
  - Selfie.
- Profile photo is separate from identity verification documents.
- Admin approves or rejects submitted verification.
- Rejected submissions may be corrected and resubmitted.
- Verification history must be preserved.

## Equipment and Listings
- Equipment represents the physical item.
- Listing represents the rental offer for that equipment.
- Equipment and Listing must not be treated as the same entity.

## Rental Requests
- Tenants submit rental requests.
- Owners can accept or reject requests.
- Accepting a request does not start the rental.

## Rental Activation
- A rental starts only after pickup has been documented and confirmed through the authorized workflow.
- Rental dates and status must be controlled by the backend.

## Pickup and Return
- Authorized admins document pickup and return.
- Photo evidence is required for both pickup and return.
- Documentation must be associated with the relevant rental.

## Extensions
- Tenants may request rental extensions.
- Owners approve or reject extension requests.
- The return deadline changes only after approval.

## Overdue Rentals
- Tenants receive reminders before the return deadline.
- A notification is sent when the rental becomes overdue.
- Owners can initiate an escalation or complaint when equipment is not returned.

## Payments
- Online payments are outside the current scope.
- No commission or automatic late-fee system is implemented.