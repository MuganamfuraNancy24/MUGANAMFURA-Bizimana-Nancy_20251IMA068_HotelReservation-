-- =============================================
-- Phase III: PDB Creation
-- Student: Nancy
-- Student ID: 20251IMA068
-- Group: B
-- Project: Hotel Reservation and Booking Management System
-- PDB Name: b_20251ima068_nancy_hotel_db
-- Oracle Version: 21c XE
-- =============================================
-- Check whether the proposed PDB name already exists

SELECT name, open_mode
FROM v$pdbs
WHERE name = 'B_20251IMA068_NANCY_HOTEL_DB';