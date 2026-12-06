\# Data Dictionary – Hotel Reservation and Booking Management System



\## 1. HOTEL Table



| Attribute | Description | Key |

|---|---|---|

| hotel\_id | Unique identifier for each hotel | PK |

| hotel\_type | Type of hotel, such as Resort Hotel or City Hotel | |

| hotel\_name | Name of the hotel | |



\## 2. CUSTOMER Table



| Attribute | Description | Key |

|---|---|---|

| customer\_id | Unique identifier for each customer | PK |

| first\_name | Customer's first name | |

| last\_name | Customer's last name | |

| email | Customer's email address | Unique |

| phone | Customer's phone number | |



\## 3. RESERVATION Table



| Attribute | Description | Key |

|---|---|---|

| reservation\_id | Unique identifier for each reservation | PK |

| customer\_id | Customer associated with the reservation | FK |

| hotel\_id | Hotel associated with the reservation | FK |

| arrival\_date | Date the guest is expected to arrive | |

| departure\_date | Date the guest is expected to leave | |

| adults | Number of adult guests | |

| children | Number of children | |

| babies | Number of babies | |

| lead\_time | Number of days between booking and arrival | |

| is\_canceled | Indicates whether the reservation was canceled | |

| reservation\_status | Current reservation status | |

| status\_date | Date of the reservation status | |

| booking\_changes | Number of changes made to the booking | |

| deposit\_type | Deposit category | |

| waiting\_list\_days | Number of days spent on the waiting list | |

| customer\_type | Category of customer booking | |

| average\_daily\_rate | Average daily rate recorded for the booking | |

| parking\_spaces\_required | Number of parking spaces requested | |

| special\_requests\_count | Number of special requests | |



\## 4. ROOM\_TYPE Table



| Attribute | Description | Key |

|---|---|---|

| room\_type\_id | Unique identifier for each room type | PK |

| room\_type\_name | Name or code of the room category | |

| description | Description of the room type | |



\## 5. ROOM Table



| Attribute | Description | Key |

|---|---|---|

| room\_id | Unique identifier for each room | PK |

| room\_number | Hotel room number | Unique |

| room\_type\_id | Category of the room | FK |

| hotel\_id | Hotel where the room is located | FK |

| room\_status | Current status of the room | |



\## 6. PAYMENT Table



| Attribute | Description | Key |

|---|---|---|

| payment\_id | Unique identifier for each payment | PK |

| reservation\_id | Reservation associated with the payment | FK |

| payment\_amount | Amount paid | |

| payment\_date | Date payment was made | |

| payment\_method | Method used to make payment | |

| payment\_status | Current payment status | |



\## 7. MEAL Table



| Attribute | Description | Key |

|---|---|---|

| meal\_id | Unique identifier for a meal plan | PK |

| meal\_code | Meal plan code | Unique |

| meal\_description | Description of the meal plan | |



\## 8. COUNTRY Table



| Attribute | Description | Key |

|---|---|---|

| country\_id | Unique identifier for a country | PK |

| country\_code | Country code from the source dataset | Unique |

| country\_name | Country name | |



\## 9. AGENT Table



| Attribute | Description | Key |

|---|---|---|

| agent\_id



