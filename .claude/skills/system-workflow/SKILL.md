# System Workflow Skill

## Purpose
Ensure that new features follow Manfaa's complete business workflows without breaking existing processes.

Before implementing or changing a workflow, review:
- `docs/system-workflow.md`
- `docs/business-rules.md`

## Main Workflows

### 1. Registration
1. User registers using a phone number.
2. OTP verification is completed.
3. User has one account type: Tenant or Owner.
4. User completes the required profile information.

### 2. Identity Verification
1. User submits the required identity documents.
2. Backend stores the submission.
3. Admin reviews the submission.
4. Admin approves or rejects it.
5. Rejected submissions can be corrected and resubmitted.

### 3. Equipment Listing
1. Owner creates an Equipment record.
2. Owner creates a Listing for the equipment.
3. Backend validates ownership and listing information.
4. Listing becomes available according to its status.

### 4. Rental Request
1. Tenant selects an available Listing.
2. Tenant submits a Rental Request.
3. Owner reviews the request.
4. Owner accepts or rejects it.
5. Acceptance alone does not activate a Rental.

### 5. Payment
1. Backend prepares the required financial amounts.
2. Tenant completes the payment process.
3. Backend verifies the provider's payment confirmation.
4. Rental proceeds only after the required payment conditions are satisfied.

Refer to `.claude/skills/payment/SKILL.md` for payment-specific implementation.

### 6. Pickup
1. Equipment pickup is arranged.
2. Authorized Admin documents the pickup.
3. Required photos and confirmation are recorded.
4. Rental becomes active after pickup is confirmed.

### 7. Extension
1. Tenant submits an extension request.
2. Owner approves or rejects it.
3. Backend updates the deadline only after approval.
4. Relevant parties receive notifications.

### 8. Return and Settlement
1. Equipment is returned.
2. Authorized Admin documents its condition and return photos.
3. Return is confirmed.
4. Backend determines the applicable settlement.
5. Required deductions, refunds, and payouts are processed according to approved rules.

Return completion and financial settlement completion are separate states.

### 9. Delayed Return
1. Tenant receives a reminder before the deadline.
2. Backend identifies overdue rentals.
3. Relevant parties receive notifications.
4. Owner can initiate the established escalation workflow.
5. Any financial deduction must follow an approved rule.

## Workflow Implementation Rules
- Do not skip required workflow stages.
- Validate every state transition on the backend.
- Prevent invalid or unauthorized transitions.
- Keep workflow status changes consistent and traceable.
- Use database transactions when multiple related records must change together.
- Handle duplicate requests safely.
- Notify relevant users after successful state changes.

## Important
Do not invent new workflow stages or change existing business behavior without reviewing the documentation and confirming the impact.