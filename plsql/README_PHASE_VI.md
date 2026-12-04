# Phase VI – Database Triggers, Restrictions and Auditing

## 1. Introduction
This phase implements database triggers, integrity restrictions, and auditing features for the Hotel Reservation and Booking Management System.

The purpose is to protect data integrity, prevent conflicting room reservations, and maintain a history of reservation status changes.

## 2. Database Triggers

### 2.1 Reservation Audit Trigger
**Trigger name:** `TRG_RESERVATION_AUDIT`

This trigger records changes to reservation statuses in the `RESERVATION_AUDIT` table.

The audit information includes:
- Reservation ID
- Old reservation status
- New reservation status
- User who made the change
- Date of the change

### 2.2 Room Overlap Prevention Trigger
**Trigger name:** `TRG_PREVENT_ROOM_OVERLAP`

This trigger prevents a room from being reserved by multiple customers for overlapping dates.

It checks reservations with `PENDING` or `CONFIRMED` status.

## 3. Database Restrictions

The following CHECK constraints were implemented:

| Constraint | Table | Rule |
|---|---|---|
| CK_ROOM_PRICE_POSITIVE | ROOM_TYPES | Price per night must be greater than zero |
| CK_GUESTS_POSITIVE | RESERVATIONS | Number of guests must be greater than zero |
| CK_PAYMENT_AMOUNT_POSITIVE | PAYMENTS | Payment amount must be greater than zero |

## 4. Testing

The following tests were performed:

1. Verified that both database triggers were enabled.
2. Verified that both triggers had no compilation errors.
3. Tested an overlapping room reservation and confirmed that it was
