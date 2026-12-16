# Database Design

This document defines the main database entities conceptually. It is not a finalized schema.

## Core Entities

| Entity | Responsibility |
|---|---|
| User | Authentication and account type |
| User Profile | Personal information |
| Identity Verification | KYC documents and review status |
| Equipment | Physical equipment owned by an Owner |
| Listing | Equipment rental offer |
| Rental Request | Tenant's rental request |
| Rental | Confirmed rental agreement and lifecycle |
| Pickup Documentation | Pickup confirmation and photos |
| Return Documentation | Return confirmation and photos |
| Extension Request | Rental extension requests |
| Notification | User notifications |
| Complaint | Disputes and escalations |

## Financial Entities

| Entity | Responsibility |
|---|---|
| Payment | Tenant payment transaction |
| Financial Ledger Entry | Immutable financial movements |
| Refund | Money returned to Tenant |
| Payout | Money transferred to Owner |
| Settlement | Final rental financial calculation |

## Important Relationships

- User has one account type: Tenant or Owner.
- Owner can own multiple Equipment records.
- Equipment can have rental Listings.
- Tenant can submit multiple Rental Requests.
- An accepted request can lead to a Rental.
- Rental has pickup and return documentation.
- Rental can have extension requests and complaints.
- Rental can have related payments and financial records.

## Design Rules

- Use foreign keys and appropriate indexes.
- Store monetary values as integer minor units (EGP piasters).
- Preserve financial history; never edit or delete ledger entries.
- Use explicit statuses for entities with lifecycles.
- Finalize columns, constraints, and relationships before creating migrations.

> This is a conceptual model. Do not treat it as a finalized ERD.