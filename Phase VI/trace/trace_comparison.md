# SQL Trace and TKPROF Comparison
## 1. Introduction

SQL Trace and TKPROF were used to examine the performance of two SELECT transactions in the Hotel Reservation and Booking Management System.

The first transaction analyzes customer reservations. The second transaction analyzes room types and their average prices.

## 2. Transactions Analyzed

### Transaction 1: Customer Analysis

This query joins CUSTOMERS and RESERVATIONS to calculate the number of reservations made by each customer.

Report: `transaction1_customer_analysis.prf`

### Transaction 2: Room Analysis

This query joins ROOM_TYPES and ROOMS to calculate the number of rooms and average price for each room type.

Report: `transaction2_room_analysis.prf`

## 3. Performance Comparison

Complete this table using the actual values displayed in the two TKPROF reports.

| Performance measure | Transaction 1 | Transaction 2 |
|---|---|---|
| Parse count | To be completed | To be completed |
| Execute count | To be completed | To be completed |
| Fetch count | To be completed | To be completed |
| CPU time | To be completed | To be completed |
| Elapsed time | To be completed | To be completed |

## 4. Discussion

The two transactions were analyzed to understand how Oracle processes SQL statements.

Parse, execute and fetch counts help explain the work performed by the database. CPU time and elapsed time help compare the processing cost of the transactions.

The actual TKPROF measurements will be used to determine which transaction required more resources.

## 5. Conclusion

SQL Trace and TKPROF provide useful information for identifying database performance characteristics. The analysis helps the developer understand SQL execution and identify opportunities for improving query performance.

## 6. Report Files

- `transaction1_customer_analysis.prf`
- `transaction2_room_analysis.prf`
