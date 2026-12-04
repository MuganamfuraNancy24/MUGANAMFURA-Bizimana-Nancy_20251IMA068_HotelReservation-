
-- Name: Muganamfura Bizimana Nancy
-- Student ID: 20251IMA068
-- Group: Individual Project
-- Project: Hotel Reservation and Booking Management System
-- Script: 02_test_exception_handling.sql

SET SERVEROUTPUT ON;

-- Test 1: Valid reservation
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 1: Valid reservation');

    CHECK_RESERVATION(2);

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/

-- Test 2: Reservation does not exist
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 2: Missing reservation');

    CHECK_RESERVATION(99999);

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/

-- Test 3: Invalid reservation ID
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 3: Zero reservation ID');

    CHECK_RESERVATION(0);

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/
