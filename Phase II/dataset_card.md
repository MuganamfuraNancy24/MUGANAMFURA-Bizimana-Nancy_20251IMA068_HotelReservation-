# Dataset Card – Hotel Reservation and Booking Management System

## 1. Dataset Name
Hotel Booking Demand Dataset

## 2. Dataset Source
- **Platform:** Kaggle
- **Dataset uploader:** Jesse Mostipak
- **Original research authors:** Nuno António, Ana de Almeida and Luís Nunes
- **Publication:** Data in Brief, Volume 22 (2019)

## 3. Dataset Link
https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand

## 4. Dataset Purpose
The dataset supports the design and development of the Hotel Reservation and Booking Management System. It provides information useful for understanding hotel bookings, customer booking behaviour, reservation details and cancellations.

## 5. Dataset Description
The dataset contains booking information from two types of hotels:
- City Hotel
- Resort Hotel

It includes reservation dates, guest numbers, length of stay, room information, booking changes, cancellations and reservation status.

## 6. Data Format
CSV (Comma-Separated Values).

## 7. Data Collection
The dataset was downloaded from Kaggle and used as the external source for the academic project. The original CSV is the raw source; database records were organized into relational tables for the Oracle implementation.

## 8. Dataset Size
- **Oracle database tables:** 13
- **Current Oracle database records:** 68
- **Database:** Oracle Database 21c
- **PDB:** XEPDB1

Note: The 68 records refer to the current Oracle project database, not the original Kaggle CSV row count.

## 9. Data License
Check the license and usage terms displayed on the original Kaggle dataset page. Record the exact license shown there before redistribution. Do not assume that Kaggle hosting automatically makes the dataset public domain.

## 10. Data Preparation
The project uses relational tables to organize hotel, room, customer, reservation, payment and service information. Primary keys, foreign keys, constraints and validation rules support data integrity.

## 11. Data Privacy
The dataset is used for academic purposes. Personal information should be handled responsibly, and sample records created for the Oracle system should not expose real individuals' private information.

## 12. Intended Use
- Identify entities and attributes.
- Analyze hotel reservation information.
- Identify relationships between data elements.
- Perform database normalization from UNF to 3NF.
- Develop an Entity Relationship Diagram (ERD).
- Create a data dictionary.
- Support the development of the hotel reservation system.

## 13. Limitations
The original dataset was created for hotel booking demand analysis. It may not contain every field or business rule required by the Kigali Grand Palace reservation system. Additional requirements were therefore considered during system design.
