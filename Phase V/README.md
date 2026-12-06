# Phase V – PL/SQL Development

**Student Name:** Muganamfura Bizimana Nancy  
**Student ID:** 20251IMA068  
**Project Name:** Hotel Reservation and Booking Management System  
**Hotel Name:** Kigali Grand Palace  
**Database:** Oracle Database 21c  

## 1. Business Problems Solved by Procedures and Functions

The stored procedures and functions will solve important business problems in the hotel reservation system.

### Stored Procedures

1. **Create Reservation:** Registers a new customer reservation and stores the reservation details in the database.
2. **Update Reservation Status:** Changes a reservation's status when its booking situation changes.
3. **Record Payment:** Records payments made by customers and links them to their reservations.
4. **Add Service to Reservation:** Allows additional hotel services to be associated with an existing reservation.

### Functions

1. **Calculate Reservation Cost:** Calculates the total estimated cost of a reservation using room charges and additional services.
2. **Check Room Availability:** Checks whether a room is available for a requested date range.
3. **Count Customer Reservations:** Returns the number of reservations made by a particular customer.
4. **Calculate Outstanding Balance:** Calculates the remaining amount after considering recorded payments.

These operations will be handled inside the database because PL/SQL allows business rules to be centralized, data validation to be performed consistently, and database operations to be reused by different application components.

## 2. Handling Changes in Column Data Types and Sizes

To make the PL/SQL programs flexible and easier to maintain, I will use Oracle's `%TYPE` and `%ROWTYPE` attributes.

- `%TYPE` will allow variables and parameters to use the same data type as existing table columns.
- `%ROWTYPE` will allow records to represent complete rows from database tables.

For example:

```sql
v_customer_id CUSTOMERS.CUSTOMER_ID%TYPE;
v_reservation RESERVATIONS%ROWTYPE;
```

This reduces hardcoding of data types and helps prevent errors when database column definitions change.

## 3. Avoiding Hardcoded Values

Values that may change will be passed through parameters or retrieved from database tables instead of being permanently written into the PL/SQL code.

Examples include:

- Room prices will be retrieved from the `ROOM_TYPES` table.
- Service prices will be retrieved from the `SERVICES` table.
- Reservation dates will be provided through parameters.
- Customer and room identifiers will be supplied or retrieved from their respective tables.
- Payment amounts and methods will be provided when recording payments.

This approach makes the system easier to update and maintain.

## 4. Exception Handling and User-Friendly Error Messages

The PL/SQL programs will include exception handling to manage errors and provide understandable messages.

Examples of Oracle exceptions include:

- `NO_DATA_FOUND`: Occurs when a requested record does not exist.
- `TOO_MANY_ROWS`: Occurs when a query expected to return one row returns multiple rows.
- `DUP_VAL_ON_INDEX`: Occurs when a duplicate value violates a unique constraint.
- `ZERO_DIVIDE`: Occurs when a calculation attempts to divide by zero.
- `VALUE_ERROR`: Occurs when a value cannot be assigned or converted correctly.

User-defined exceptions will also be created for business rules, such as invalid reservation dates, unavailable rooms, or invalid payment amounts.

`RAISE_APPLICATION_ERROR` will be used to return meaningful application-specific error messages.

## 5. Transaction Management: COMMIT, ROLLBACK and SAVEPOINT

Transaction management will protect the accuracy and consistency of hotel reservation data.

- **COMMIT:** Saves successful database changes permanently.
- **ROLLBACK:** Cancels uncommitted changes when an operation fails.
- **SAVEPOINT:** Creates a point within a transaction to which changes can be rolled back.

For example, when creating a reservation and recording related information, the operations should be handled carefully to avoid incomplete records.

The application or calling transaction will control when successful changes are committed. Procedures will avoid unnecessary commits so that callers can manage related operations together. Savepoints and rollback will be demonstrated during transaction testing.

## 6. Meaning and Business Use of Window Functions

Window functions will be used to analyze hotel reservation and payment data without combining all rows into a single result.

The planned analyses include:

1. **Ranking Customers by Number of Reservations:** Uses `RANK()` to identify customers with the highest booking activity. This can help management understand customer booking patterns.
2. **Ranking Room Types by Revenue:** Uses `DENSE_RANK()` to compare room types based on generated reservation revenue. This can support room pricing and marketing decisions.
3. **Monthly Payment Trends:** Uses `LAG()` to compare payment totals between periods. This can help management understand changes in payment activity.
4. **Running Payment Total:** Uses `SUM() OVER()` to calculate cumulative payments over time. This helps monitor the growth of recorded payments.
5. **Ranking Reservations by Booking Date:** Uses `ROW_NUMBER()` to arrange reservations in chronological order, helping management review booking activity.

Each analytical query will include its business question and an explanation of the result.

## 7. Proving That Every PL/SQL Object Compiles Successfully

I will verify compilation using Oracle SQL Developer and Oracle data dictionary views.

The following commands will help check compilation:

```sql
SHOW ERRORS;
```

To check compilation errors for stored objects:

```sql
SELECT NAME, TYPE, LINE, POSITION, TEXT
FROM USER_ERRORS
ORDER BY NAME, SEQUENCE;
```

To check the status of stored objects:

```sql
SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_TYPE IN (
    'PROCEDURE',
    'FUNCTION',
    'PACKAGE',
    'PACKAGE BODY'
)
ORDER BY OBJECT_TYPE, OBJECT_NAME;
```

A successful compilation should show `VALID` for the relevant objects and no compilation errors in `USER_ERRORS`.

I will also execute each procedure and function using normal, edge-case, and invalid-input tests and save screenshots of the results.

## 8. Naming Conventions

Consistent naming conventions will make the PL/SQL code easier to understand, organize, and maintain.

| Database Object | Naming Convention | Example |
|---|---|---|
| Procedures | `PRC_` | `PRC_CREATE_RESERVATION` |
| Functions | `FN_` | `FN_RESERVATION_COST` |
| Packages | `PKG_` | `PKG_RESERVATION_MGMT` |
| Explicit cursors | `CUR_` | `CUR_PENDING_RESERVATIONS` |
| Exceptions | `EX_` | `EX_INVALID_DATES` |
| Parameters | `P_` | `P_CUSTOMER_ID` |
| Local variables | `V_` | `V_TOTAL_AMOUNT` |
| Constants | `C_` | `C_MAX_GUESTS` |

These conventions distinguish database objects, parameters, variables, and exceptions. They also improve readability and reduce confusion during development.

---

## Conclusion

Phase V will develop reusable PL/SQL procedures, functions, packages, explicit cursors, bulk-processing operations, and analytical queries for the Hotel Reservation and Booking Management System.

The implementation will focus on data accuracy, exception handling, transaction management, code reusability, and meaningful business analysis. All developed objects will be tested and documented to demonstrate that they work correctly with the existing Oracle database schema.
