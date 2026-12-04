
-- Name: Muganamfura Bizimana Nancy
-- Student ID: 20251IMA068
-- Group: Individual Project
-- Project: Hotel Reservation and Booking Management System
-- Test: CHECK_ROOM_AVAILABILITY

SET SERVEROUTPUT ON;

-- Test 1: Available room
DECLARE
    v_result VARCHAR2(10);
BEGIN
    CHECK_ROOM_AVAILABILITY(
        3,
        DATE '2026-12-10',
        DATE '2026-12-12',
        v_result
    );

    DBMS_OUTPUT.PUT_LINE('Test 1 - Expected: YES');
    DBMS_OUTPUT.PUT_LINE('Test 1 - Actual: ' || v_result);
END;
/

-- Test 2: Room with an existing reservation
DECLARE
    v_result VARCHAR2(10);
BEGIN
    CHECK_ROOM_AVAILABILITY(
        2,
        DATE '2026-12-02',
        DATE '2026-12-05',
        v_result
    );

    DBMS_OUTPUT.PUT_LINE('Test 2 - Expected: NO');
    DBMS_OUTPUT.PUT_LINE('Test 2 - Actual: ' || v_result);
END;
/

-- Test 3: Invalid room ID
BEGIN
    DECLARE
        v_result VARCHAR2(10);
    BEGIN
        CHECK_ROOM_AVAILABILITY(
            99999,
            DATE '2026-12-10',
            DATE '2026-12-12',
            v_result
        );
    END;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 3 - Expected error: ORA-20032');
        DBMS_OUTPUT.PUT_LINE('Test 3 - Actual: ' || SQLERRM);
END;
/
