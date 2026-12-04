
-- Name: Muganamfura Bizimana Nancy
-- Student ID: 20251IMA068
-- Group: Individual Project
-- Project: Hotel Reservation and Booking Management System
-- Script: 05_check_room_availability.sql

CREATE OR REPLACE PROCEDURE CHECK_ROOM_AVAILABILITY (
    p_room_id IN ROOMS.ROOM_ID%TYPE,
    p_check_in IN RESERVATIONS.CHECK_IN_DATE%TYPE,
    p_check_out IN RESERVATIONS.CHECK_OUT_DATE%TYPE,
    p_is_available OUT VARCHAR2
)
AS
    v_room_status ROOMS.ROOM_STATUS%TYPE;
    v_conflicts NUMBER;

    ex_invalid_dates EXCEPTION;
    ex_room_missing EXCEPTION;
BEGIN
    -- Validate dates
    IF p_check_in IS NULL
       OR p_check_out IS NULL
       OR p_check_out <= p_check_in THEN
        RAISE ex_invalid_dates;
    END IF;

    -- Check that the room exists
    BEGIN
        SELECT ROOM_STATUS
        INTO v_room_status
        FROM ROOMS
        WHERE ROOM_ID = p_room_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE ex_room_missing;
    END;

    -- Check for existing reservations
    SELECT COUNT(*)
    INTO v_conflicts
    FROM RESERVATIONS
    WHERE ROOM_ID = p_room_id
      AND RESERVATION_STATUS IN ('PENDING', 'CONFIRMED')
      AND CHECK_IN_DATE < p_check_out
      AND CHECK_OUT_DATE > p_check_in;

    IF v_room_status = 'MAINTENANCE' OR v_conflicts > 0 THEN
        p_is_available := 'NO';
    ELSE
        p_is_available := 'YES';
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'Room availability: ' || p_is_available
    );

EXCEPTION
    WHEN ex_invalid_dates THEN
        RAISE_APPLICATION_ERROR(
            -20031,
            'Invalid dates: check-out must be after check-in.'
        );

    WHEN ex_room_missing THEN
        RAISE_APPLICATION_ERROR(
            -20032,
            'Room does not exist.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20039,
            'Availability check error: ' || SQLERRM
        );
END CHECK_ROOM_AVAILABILITY;
/
