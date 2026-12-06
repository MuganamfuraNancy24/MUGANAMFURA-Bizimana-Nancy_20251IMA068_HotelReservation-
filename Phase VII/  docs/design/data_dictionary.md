\# Data Dictionary – Hotel Reservation and Booking Management System



\## 1. HOTEL Table



Column	Description	Key

HOTEL\_ID	Unique hotel identifier	PK

HOTEL\_NAME	Name of the hotel

HOTEL\_TYPE	Type or category of hotel

ADDRESS	Hotel physical address

CITY	City where the hotel is located

COUNTRY	Country where the hotel is located

PHONE	Hotel contact number

EMAIL	Hotel email address

STATUS	Current hotel status



\## 2. CUSTOMER Table

| Attribute | Description | Key |

|---|---|---|

| CUSTOMER\_ID | Unique identifier for each customer | PK |

| FIRST\_NAME | Customer's first name | |

| LAST\_NAME | Customer's last name | |

| EMAIL | Customer's email address | Unique |

| PHONE | Customer's phone number | |

| COUNTRY | Country of the customer | |

| CREATED\_AT | Date the customer record was created | |



\## 3. RESERVATION Table



| Attribute | Description | Key |

|---|---|---|

| RESERVATION\_ID | Unique identifier for each reservation | PK |

| CUSTOMER\_ID | Customer associated with the reservation | FK |

| ROOM\_ID | Room assigned to the reservation | FK |

| CHECK\_IN\_DATE | Date the guest is expected to check in | |

| CHECK\_OUT\_DATE | Date the guest is expected to check out | |

| BOOKING\_DATE | Date the reservation was created | |

| RESERVATION\_STATUS | Current status of the reservation | |

| NUMBER\_OF\_GUESTS | Number of guests included in the reservation | |

\## 4. ROOM\_TYPES Table



| Attribute | Description | Key |

|---|---|---|

| ROOM\_TYPE\_ID | Unique identifier for each room type | PK |

| TYPE\_NAME | Name of the room category | |

| DESCRIPTION | Description of the room type | |

| PRICE\_PER\_NIGHT | Price charged per night for this room type | |

\## 5. ROOMS Table



| Attribute | Description | Key |

|---|---|---|

| ROOM\_ID | Unique identifier for each room | PK |

| HOTEL\_ID | Hotel where the room is located | FK |

| ROOM\_TYPE\_ID | Category of the room | FK |

| ROOM\_NUMBER | Room number assigned by the hotel | |

| FLOOR\_NUMBER | Floor where the room is located | |

| ROOM\_STATUS | Current status of the room | |



\## 6. PAYMENT Table



| Attribute | Description | Key |

|---|---|---|

| PAYMENT\_ID | Unique identifier for each payment | PK |

| RESERVATION\_ID | Reservation associated with the payment | FK |

| PAYMENT\_DATE | Date the payment was made | |

| AMOUNT | Amount paid by the customer | |

| PAYMENT\_METHOD | Method used to make the payment | |

| PAYMENT\_STATUS | Current status of the payment | |

| TRANSACTION\_REFERENCE | Reference identifying the payment transaction | |

&#x20;

\## 7. EMPLOYEES Table



| Attribute | Description | Key |

|---|---|---|

| EMPLOYEE\_ID | Unique identifier for each employee | PK |

| FIRST\_NAME | Employee's first name | |

| LAST\_NAME | Employee's last name | |

| JOB\_TITLE | Employee's job position | |

| EMAIL | Employee's email address | |

| PHONE | Employee's phone number | |

| HIRE\_DATE | Date the employee was hired | |

| SALARY | Employee's salary | |

| EMPLOYEE\_STATUS | Current employment status | |



\## 8. SERVICES Table



| Attribute | Description | Key |

|---|---|---|

| SERVICE\_ID | Unique identifier for each service | PK |

| SERVICE\_NAME | Name of the hotel service | |

| DESCRIPTION | Description of the service | |

| SERVICE\_PRICE | Price charged for the service | |

| SERVICE\_STATUS | Current availability status of the service | |



\## 9. RESERVATION\_SERVICES Table



| Attribute | Description | Key |

|---|---|---|

| RESERVATION\_SERVICE\_ID | Unique identifier for each reservation service record | PK |

| RESERVATION\_ID | Reservation associated with the service | FK |

| SERVICE\_ID | Service selected by the customer | FK |

| QUANTITY | Number of units of the service requested | |

| SERVICE\_DATE | Date the service is provided or requested | |

\## 10. RESERVATION\_AUDIT Table



| Attribute | Description | Key |

|---|---|---|

| AUDIT\_ID | Unique identifier for each audit record | PK |

| RESERVATION\_ID | Reservation whose status was changed | FK |

| OLD\_STATUS | Previous reservation status | |

| NEW\_STATUS | New reservation status | |

| CHANGED\_BY | User who made the status change | |

| CHANGE\_DATE | Date the status change occurred | |



\## 11. ROOM\_BULK\_LOG Table



| Attribute | Description | Key |

|---|---|---|

| LOG\_ID | Unique identifier for each room log record | PK |

| ROOM\_ID | Room associated with the log entry | FK |

| LOG\_DATE | Date the room operation was recorded | |

