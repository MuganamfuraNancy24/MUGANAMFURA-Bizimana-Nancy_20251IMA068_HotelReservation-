# HOTEL RESERVATION AND BOOKING MANAGEMENT SYSTEM

## Project Information

| Item | Details |
|---|---|
| Project Name | Hotel Reservation and Booking Management System |
| Hotel Name | Kigali Grand Palace |
| Student Name | Muganamfura Bizimana Nancy |
| Student ID | 20251IMA068 |
| Database Management System | Oracle Database 21c |
| Database Tool | Oracle SQL Developer |
| Pluggable Database (PDB) | XEPDB1 |
| Database Schema | HOTEL_USER |
| Project Phase | Phase VII – Final Documentation and Presentation |

## 1. Project Overview

The Hotel Reservation and Booking Management System is a database project developed to support the management of hotel operations, including customer records, room information, reservations and payments.

The project uses Oracle Database 21c and PL/SQL to organize hotel information, maintain data accuracy, enforce business rules and support secure database operations.

The system is designed around Kigali Grand Palace as the example hotel.

## 2. Problem Statement

Manual hotel reservation processes can create difficulties in organizing customer information, tracking room availability, managing reservations and monitoring payments.

These processes may result in duplicate records, inaccurate information, delayed services and difficulties retrieving important hotel information.

This project addresses these challenges by developing a structured relational database system for hotel reservation and booking management.

## 3. Project Objectives

The main objectives are:

- To design and implement a relational hotel database.
- To manage hotel rooms, room types and customer information.
- To record and manage hotel reservations.
- To manage payment information.
- To implement business rules using PL/SQL.
- To enforce data integrity using constraints.
- To improve database security through access control and auditing.
- To support hotel management through reporting and analytics.

## 4. Dataset Information

The project uses the Hotel Booking Demand Dataset.

**Dataset source:** Kaggle

**Dataset link:**  
https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand

**Dataset authors:** Nuno António, Ana de Almeida and Luís Nunes.

**Publication:** Data in Brief, Volume 22, 2019.

The dataset contains hotel booking information from City Hotel and Resort Hotel. It is used as a reference dataset for understanding hotel booking operations and supporting the database design.

The original dataset is maintained in the project's `data/raw/` directory.

For dataset size and redistribution licence information, refer to `data/raw/dataset_card.md`. Check the original dataset licence before redistributing the raw CSV files.

## 5. Business Process

The main hotel reservation process includes:

1. A customer requests a room.
2. The hotel checks room availability.
3. The customer selects a room.
4. The reservation information is recorded.
5. Payment information is recorded.
6. The reservation status is updated.
7. Hotel staff manage customer and reservation records.

**Business process diagram:**  
`docs/business_process/`

## 6. Database Design

The database is implemented using Oracle Database 21c.

The project includes the following main tables:

- HOTELS
- ROOM_TYPES
- ROOMS
- CUSTOMERS
- RESERVATIONS
- PAYMENTS

Additional database tables support the other project requirements.

The design uses primary keys, foreign keys and constraints to maintain relationships and data integrity.

### Database Design Documents

- Entity Relationship Diagram (ERD): `docs/design/erd.png`
- Data Dictionary: `docs/design/data_dictionary.md`
- Normalization Document: `docs/design/normalization.md`

## 7. Database Implementation

The project database is implemented in the `XEPDB1` pluggable database using the `HOTEL_USER` schema.

The implementation includes:

- Database tables and relationships.
- Primary and foreign key constraints.
- Data validation constraints.
- Views for retrieving useful information.
- Stored procedures and functions.
- Triggers for enforcing business rules.
- SQL queries for hotel information and analysis.

### Database Setup

The database setup scripts are organized under:

`database/setup/`

Run the scripts in the documented order, using the appropriate SYSDBA or HOTEL_USER connection as specified in each script.

The project uses Oracle Database 21c and SQL Developer.

## 8. PL/SQL Implementation

PL/SQL is used to implement database operations and business rules.

The project includes:

- Stored procedures for database operations.
- Functions for calculations and validation.
- Triggers for automatic database actions.
- Packages for organizing related operations.
- Analytical queries and views.

The PL/SQL source files are organized under:

`plsql/`

## 9. Security and Auditing

Security is an important part of the project.

The implemented security features include:

- Database user privileges and access control.
- Validation of database operations.
- Restrictions on selected INSERT, UPDATE and DELETE operations.
- Holiday and weekday checking through a PL/SQL function.
- Trigger-based enforcement of business rules.
- An audit log for recording permitted and denied operations.
- Bind variables to support safer SQL execution.

The security implementation and testing evidence are available under:

`plsql/triggers/`  
`tests/`  
`screenshots/`

## 10. Data Pipeline

The project data pipeline describes the movement of data from the original dataset through inspection, preparation, database design and implementation.

The main stages are:

1. Dataset collection.
2. Data inspection and validation.
3. Database design and normalization.
4. Oracle database implementation.
5. PL/SQL development.
6. Security and auditing.
7. Innovation and analytical reporting.
8. Testing and documentation.

**Data pipeline diagram:**  
`docs/pipeline/data_pipeline.png`

## 11. Innovation: Hotel Reservation Analytics Dashboard

The proposed innovation is the Hotel Reservation Analytics Dashboard for Kigali Grand Palace.

The dashboard is intended to help hotel management monitor:

- Total customers.
- Total reservations.
- Available and occupied rooms.
- Reservation statuses.
- Total payments.

The dashboard is intended to support better monitoring and decision-making in hotel operations.

**Implementation status:** The dashboard connection to the local Oracle `XEPDB1` database and its testing must be completed before it can be presented as a fully working innovation.

## 12. Testing and Validation

Testing is used to verify database operations, relationships, constraints, PL/SQL functionality and security rules.

The project testing evidence is organized under:

- `tests/`
- `screenshots/`
- `trace/`

Testing includes database operations, invalid inputs, business-rule restrictions, auditing and access-control checks.

Performance comparison using actual TKPROF statistics should be included when the trace analysis is finalized.

## 13. Challenges Encountered

Some challenges encountered during development include:

- Database privilege and user-access problems.
- Managing relationships between database tables.
- Correcting foreign-key and constraint errors.
- Implementing PL/SQL functions, procedures and triggers.
- Testing database security and auditing.
- Configuring the Oracle database environment.

These challenges provided practical experience in database development, troubleshooting and implementation.

## 14. Future Improvements

Possible future improvements include:

- Completing and connecting the analytics dashboard.
- Adding online room booking.
- Integrating online payment services.
- Adding email and SMS reservation notifications.
- Improving hotel management reports.
- Adding more advanced reservation analytics.

## 15. Project Repository Structure

The project is organized into the following main directories:

```text
HotelReservation/
│
├── data/
│   └── raw/
│       └── dataset_card.md
│
├── database/
│   └── setup/
│
├── docs/
│   ├── business_process/
│   ├── design/
│   ├── pipeline/
│   ├── presentation/
│   ├── proposal/
│   ├── research/
│   └── phase6_report.pdf
│
├── innovation/
│
├── plsql/
│   ├── procedures/
│   ├── functions/
│   ├── packages/
│   ├── analytics/
│   └── triggers/
│
├── queries/
├── screenshots/
├── tests/
├── trace/
│
└── README.md
```

## 16. References

António, N., de Almeida, A., & Nunes, L. (2019). Hotel booking demand datasets. *Data in Brief, 22*.

Mostipak, J. (n.d.). *Hotel booking demand dataset* [Data set]. Kaggle. https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand

Oracle. (n.d.). *Oracle Database 21c documentation*. https://docs.oracle.com/en/database/oracle/oracle-database/21/

Oracle. (n.d.). *Oracle Application Express documentation*. https://docs.oracle.com/en/database/oracle/apex/

Additional references should be added from the actual research sources used in the project. Access dates, publication details and authors should be checked before final submission.

## 17. Conclusion

The Hotel Reservation and Booking Management System demonstrates the application of relational database design, Oracle SQL and PL/SQL in developing a structured hotel management database.

The project provides a foundation for managing hotel information, customers, rooms, reservations and payments while applying data integrity, business rules, security and auditing.

The project also proposes an analytics dashboard to support hotel management and future improvements.

---

**Prepared by:** Muganamfura Bizimana Nancy  
**Student ID:** 20251IMA068  
**Project:** Hotel Reservation and Booking Management System  
**Hotel:** Kigali Grand Palace
