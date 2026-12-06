# Database Normalization
## Hotel Reservation and Booking Management System

### 1. Introduction
Database normalization is the process of organizing data into related tables to reduce duplication, improve data integrity and make database management easier.

The Kigali Grand Palace Hotel Reservation and Booking Management System uses Oracle Database 21c.

### 2. First Normal Form (1NF)
A table is in First Normal Form when:
- Each column contains a single value.
- Each record can be uniquely identified.
- There are no repeating groups of columns.

In this project, information is organized into separate tables such as CUSTOMERS, HOTELS, ROOMS, ROOM_TYPES and RESERVATIONS.

### 3. Second Normal Form (2NF)
A table is in Second Normal Form when:
- It is already in 1NF.
- Every non-key attribute depends on the whole primary key.
- Partial dependencies are eliminated.

The project separates customer, room and reservation information into different tables. This helps prevent customer and room details from being unnecessarily repeated in reservation records.

### 4. Third Normal Form (3NF)
A table is in Third Normal Form when:
- It is already in 2NF.
- Non-key attributes depend on the primary key, not on other non-key attributes.
- Transitive dependencies are eliminated.

For example:
- Room type information is stored in ROOM_TYPES rather than repeated in ROOMS.
- Customer information is stored in CUSTOMERS rather than repeated in every reservation.
- Payment information is stored separately in PAYMENTS.

### 5. Main Database Tables

The project contains 13 tables:

1. HOTELS
2. ROOM_TYPES
3. ROOMS
4. CUSTOMERS
5. RESERVATIONS
6. PAYMENTS
7. EMPLOYEES
8. SERVICES
9. RESERVATION_SERVICES
10. HOLIDAYS
11. DML_AUDIT_LOG
12. RESERVATION_AUDIT
13. ROOM_BULK_LOG

### 6. Benefits of Normalization
- Reduces unnecessary data duplication.
- Improves data consistency.
- Makes database maintenance easier.
- Supports reliable relationships between tables.
- Helps maintain data integrity.

### 7. Conclusion
Normalization provides a structured foundation for the Hotel Reservation and Booking Management System. Separating hotel, room, customer, reservation, payment and service information supports better database organization and maintenance.

The final normalization of each table should be verified against its actual columns, primary keys and functional dependencies.
