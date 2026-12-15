# Manfaa — Project Overview

## Project Description
Manfaa is an equipment rental platform connecting equipment owners with tenants through a mobile application.

The platform enables equipment owners to publish rental listings and tenants to discover equipment, submit rental requests, and manage their rentals.

## System Components
- Mobile Application: Flutter
- Backend: Laravel REST API
- Database: MySQL
- Authentication: Laravel Sanctum
- Repository: Single repository containing mobile and backend projects.

## User Roles
- Tenant
- Owner
- Admin

Each registered user has exactly one account type: Tenant or Owner.

## Core Modules
- Authentication
- Identity Verification (KYC)
- User Profiles
- Equipment
- Listings
- Rental Requests
- Rentals
- Pickup and Return Documentation
- Rental Extensions
- Notifications
- Complaints
- Admin Management

## Business Scope
- Online rental management.
- No online payment integration in the current scope.
- No commission calculation.
- No automatic late fees.

## Architecture
- Backend: Laravel modular organization with clear separation of responsibilities.
- Mobile: Feature-First Clean Architecture.
- Backend is the source of truth for business rules and rental state transitions.