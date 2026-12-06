\# Database Normalization – Hotel Reservation and Booking Management System



\## 1. Identified Entities



Based on the hotel booking dataset and the requirements of the Hotel Reservation and Booking Management System, the following entities have been initially identified:



\### 1. Hotel

Stores information about the hotels included in the system.



\### 2. Customer

Stores information about guests who make reservations.



\### 3. Reservation

Stores booking information, including arrival dates, length of stay, number of guests, booking status, and cancellation information.



\### 4. Room

Stores information about individual hotel rooms.



\### 5. Room Type

Stores the categories of rooms, such as standard, deluxe, or suite, and their related characteristics.



\### 6. Payment

Stores information about payments associated with reservations.



\### 7. Meal

Stores meal-plan information associated with bookings.



\### 8. Country

Stores country information associated with guests.



\### 9. Agent

Stores information about booking agents or agencies involved in reservations.



\## 2. Purpose of Entity Identification



Entity identification helps organize the booking data into related groups of information. It reduces unnecessary repetition, supports clear relationships between records, and provides the foundation for normalization, the logical ERD, and the data dictionary.

\---



\## 3. Unnormalized Form (UNF)



The original Hotel Booking Demand dataset is considered to be in Unnormalized Form (UNF) for the purpose of this design analysis because information about hotels, booking details, guest counts, meal plans, market segments, agents, and booking status is stored together in a single large dataset.



\### Original Dataset Fields



The dataset contains the following fields:



\- hotel

\- is\_canceled

\- lead\_time

\- arrival\_date\_year

\- arrival\_date\_month

\- arrival\_date\_week\_number

\- arrival\_date\_day\_of\_month

\- stays\_in\_weekend\_nights

\- stays\_in\_week\_nights

\- adults

\- children

\- babies

\- meal

\- country

\- market\_segment

\- distribution\_channel

\- is\_repeated\_guest

\- previous\_cancellations

\- previous\_bookings\_not\_canceled

\- reserved\_room\_type

\- assigned\_room\_type

\- booking\_changes

\- deposit\_type

\- agent

\- company

\- days\_in\_waiting\_list

\- customer\_type

\- adr

\- required\_car\_parking\_spaces

\- total\_of\_special\_requests

\- reservation\_status

\- reservation\_status\_date



\### Problems Identified in UNF



1\. Hotel and booking information are stored together in one table.

2\. Guest-related values and booking details are combined in the same dataset.

3\. Categorical values such as meal, country, market segment, and distribution channel are repeated across many records.

4\. Hotel booking information may be difficult to maintain efficiently when all details are stored together.

5\. The dataset needs to be structured into related entities to improve organization, reduce redundancy, and support database management.



\### Example of UNF Structure



| Hotel | Country | Meal | Arrival Year | Reservation Status |

|---|---|---|---|---|

| Resort Hotel | PRT | BB | 2015 | Check-Out |

| Resort Hotel | PRT | BB | 2015 | Check-Out |

| City Hotel | GBR | HB | 2016 | Canceled |



This example illustrates how different booking details are stored together in the original dataset.



\## 4. First Normal Form (1NF)



First Normal Form (1NF) requires each column to contain atomic (single) values, each record to be represented as a row, and repeating groups to be avoided.



\### Steps Applied to the Dataset



1\. Each booking record is represented in an individual row.

2\. Each column stores a single value, such as hotel type, arrival year, meal type, or reservation status.

3\. The dataset uses separate columns for arrival year, month, week number, and day rather than combining all arrival information into one field.

4\. The dataset contains no repeating groups of columns for multiple bookings within one record.

5\. A unique Booking ID will be introduced in the proposed database design to identify each reservation record.



\### 1NF Structure



The original dataset is treated as a single relation with individual booking records and atomic attributes. It will be further reorganized into related tables during the 2NF and 3NF stages.



\### Conclusion



The dataset's structure appears to satisfy the basic atomic-value requirement of 1NF based on the initial inspection. A unique identifier will be added in the proposed database design to ensure each record can be uniquely identified.



\## 5. Second Normal Form (2NF)



Second Normal Form (2NF) requires a relation to be in 1NF and to have no partial dependencies. A partial dependency occurs when a non-key attribute depends on only part of a composite primary key.



\### Analysis of the Original Dataset



The original dataset contains individual booking records and does not provide a clearly defined primary key in the listed columns. Therefore, a Booking ID will be introduced in the proposed design to uniquely identify each booking.



Because the proposed booking record will use a single-column primary key (Booking ID), the original dataset does not demonstrate a partial dependency based on a composite primary key. However, repeated information about hotels, meal plans, countries, agents, and other categories indicates that further decomposition is useful for the proposed database design.



\### Proposed Decomposition



The data will be organized into related entities:



1\. HOTEL – stores hotel information.

2\. RESERVATION – stores booking-specific information.

3\. ROOM TYPE – stores room-category information.

4\. AGENT – stores agent information.

5\. COUNTRY – stores country information.

6\. MEAL – stores meal-plan information.



\### Purpose of Decomposition



The proposed decomposition separates descriptive information from reservation-specific information. This helps reduce repeated data and makes the database easier to maintain.



\### Conclusion



The original dataset does not clearly demonstrate a partial dependency with a composite key. The proposed design introduces a Booking ID and separates related descriptive entities as part of the database normalization process.



\## 6. Third Normal Form (3NF)



Third Normal Form (3NF) requires a relation to be in 2NF and to have no transitive dependencies between non-key attributes.



A transitive dependency occurs when a non-key attribute depends on another non-key attribute rather than directly on the primary key.



\### Problems Identified



In the hotel booking dataset, descriptive information such as hotel category, meal description, country names, agent information, and room-category details may be repeated across multiple booking records.



Keeping such descriptive information together with reservation records may lead to unnecessary repetition and update, insertion, and deletion anomalies.



\### Proposed 3NF Decomposition



The proposed database design separates the information into the following related tables:



1\. HOTEL – stores hotel information.

2\. CUSTOMER – stores customer information.

3\. RESERVATION – stores reservation-specific details.

4\. ROOM – stores individual room information.

5\. ROOM\_TYPE – stores room-category information.

6\. PAYMENT – stores payment details associated with reservations.

7\. MEAL – stores meal-plan descriptions.

8\. COUNTRY – stores country information.

9\. AGENT – stores agent information.



\### How the Proposed Design Supports 3NF



\- Descriptive information is stored separately from reservation-specific information.

\- Each proposed table will have a primary key.

\- Related tables will be connected using foreign keys.

\- Descriptive information will not need to be unnecessarily repeated in reservation records.

\- The final design will be reviewed to ensure that non-key attributes depend on their table's key rather than on another non-key attribute.



\### Conclusion



The proposed decomposition aims to achieve Third Normal Form (3NF) by organizing hotel booking information into related entities, reducing redundancy, and improving data consistency and maintenance.



The final 3NF structure will be validated during logical ERD and data dictionary development.









\## 7. Field Mapping



Field mapping identifies where each original dataset field will be stored in the proposed normalized database. It also identifies fields that require conversion or additional processing before loading.



\### 7.1 Hotel and Reservation Fields



| Original Field | Target Table | Target Column | Required Conversion |

|---|---|---|---|

| hotel | HOTEL | hotel\_type | Text to standardized category |

| is\_canceled | RESERVATION | is\_canceled | Integer to Boolean |

| lead\_time | RESERVATION | lead\_time | Text/number validation |

| arrival\_date\_year | RESERVATION | arrival\_year | Number |

| arrival\_date\_month | RESERVATION | arrival\_month | Text to month number |

| arrival\_date\_week\_number | RESERVATION | arrival\_week\_number | Number |

| arrival\_date\_day\_of\_month | RESERVATION | arrival\_day | Number |

| stays\_in\_weekend\_nights | RESERVATION | weekend\_nights | Number |

| stays\_in\_week\_nights | RESERVATION | week\_nights | Number |



\### 7.2 Guest and Meal Fields



| Original Field | Target Table | Target Column | Required Conversion |

|---|---|---|---|

| adults | RESERVATION | adults | Number |

| children | RESERVATION | children | Number; handle missing values |

| babies | RESERVATION | babies | Number |

| meal | MEAL | meal\_code | Text to standardized category |

| country | COUNTRY | country\_code | Standardize country code |



\### 7.3 Booking Channel Fields



| Original Field | Target Table | Target Column | Required Conversion |

|---|---|---|---|

| market\_segment | MARKET\_SEGMENT | segment\_name | Text standardization |

| distribution\_channel | DISTRIBUTION\_CHANNEL | channel\_name | Text standardization |

| is\_repeated\_guest | CUSTOMER | is\_repeated\_guest | Integer to Boolean |

| previous\_cancellations | CUSTOMER | previous\_cancellations | Number |

| previous\_bookings\_not\_canceled | CUSTOMER | previous\_bookings\_not\_canceled | Number |





\### 7.4 Room, Booking and Additional Fields



| Original Field | Target Table | Target Column | Required Conversion |

|---|---|---|---|

| reserved\_room\_type | ROOM\_TYPE | reserved\_room\_type\_code | Text standardization |

| assigned\_room\_type | ROOM\_TYPE | assigned\_room\_type\_code | Text standardization |

| booking\_changes | RESERVATION | booking\_changes | Number |

| deposit\_type | RESERVATION | deposit\_type | Text standardization |

| agent | AGENT | agent\_id | Convert/validate identifier; handle missing values |

| company | COMPANY | company\_id | Convert/validate identifier; handle missing values |

| days\_in\_waiting\_list | RESERVATION | waiting\_list\_days | Number |

| customer\_type | RESERVATION | customer\_type | Text standardization |

| adr | RESERVATION | average\_daily\_rate | Numeric/decimal |

| required\_car\_parking\_spaces | RESERVATION | parking\_spaces\_required | Number |

| total\_of\_special\_requests | RESERVATION | special\_requests\_count | Number |

| reservation\_status | RESERVATION | reservation\_status | Text standardization |

| reservation\_status\_date | RESERVATION | status\_date | Date conversion |



\### 7.5 Mapping Notes



1\. The original dataset does not contain customer names or customer contact information. A separate CUSTOMER table in the proposed system will require additional data sources.

2\. The dataset contains reserved and assigned room-type codes, but it does not contain individual room numbers.

3\. The original dataset does not contain actual payment transactions. A PAYMENT table will require additional data collection.

4\. Agent and company values may be identifiers rather than complete agent or company profiles.

5\. Some original values may be missing and will be assessed during data quality checks.

6\. The field mapping is a proposed design mapping and will be reviewed during ERD development.









