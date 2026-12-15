# Manfaa — Database Design Reference

This document defines the conceptual entities and their responsibilities.
Detailed migrations and database constraints belong to the backend implementation.

## Core Entities

### User
Represents a registered platform user.

Responsibilities:
- Phone-based identity.
- Account type.
- Account status.
- User profile relationship.

### Profile
Stores user profile information separately from authentication data.

### Identity Verification
Stores submitted identity documents, review status, and verification history.

### Equipment
Represents the physical equipment owned by an Owner.

### Listing
Represents the rental offer associated with equipment.

### Rental Request
Represents a Tenant's request to rent a listing.

### Rental
Represents an actual rental after the required pickup confirmation.

### Pickup Documentation
Stores pickup confirmation details and required evidence.

### Return Documentation
Stores return confirmation details and required evidence.

### Extension Request
Represents a request to extend an active rental and its approval outcome.

### Notification
Stores or tracks platform notifications.

### Complaint
Represents escalations and disputes related to rental operations.

## Design Principles
- Keep Equipment separate from Listing.
- Keep Rental Request separate from Rental.
- Preserve identity-verification review history.
- Preserve pickup and return evidence.
- Enforce business-critical state transitions on the backend.
- Use foreign keys and appropriate constraints to maintain integrity.

## Implementation Note
This is a conceptual reference, not a finalized ERD.
The actual schema should be established through reviewed migrations.