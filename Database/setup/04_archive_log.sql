-- =============================================
-- Phase III: Archive Log Mode Verification
-- Student: Nancy
-- Student ID: 20251IMA068
-- Group: B
-- Project: Hotel Reservation and Booking Management System
-- =============================================

SELECT log_mode
FROM v$database;

-- Result: NOARCHIVELOG
-- Note: Archive log mode is a CDB-level setting.
-- Enabling it requires a database restart and should
-- only be done on an authorized local installation.