
-- =====================================================
-- Name: Muganamfura Bizimana Nancy
-- Student ID: 20251IMA068
-- Group: Individual Project
-- Project: Hotel Reservation and Booking Management System
-- Script: 02_add_reservation.sql
-- Purpose: Create a reservation with validation
-- =====================================================

CREATE OR REPLACE PROCEDURE ADD_RESERVATION (
    p_customer_id IN CUSTOMERS.CUSTOMER_ID%TYPE,
    p_room_id IN ROOMS.ROOM_ID%TYPE,
    p_check_in IN RESERVATIONS.CHECK_IN_DATE%TYPE,
    p_check_out IN RESERVATIONS.CHECK_OUT_DATE%TYPE,
    p_guests IN RESERVATIONS.NUMBER_OF_GUESTS%TYPE,
    p_reservation_id OUT RESERVATIONS.RESERVATION_ID%TYPE
)
AS
    v_customer_id CUSTOMERS.CUSTOMER_ID%TYPE;
    v_room_status ROOMS.ROOM_STATUS%TYPE;
    v_conflicts NUMBER;

    ex_invalid_dates EXCEPTION;
    ex_invalid_guests EXCEPTION;
    ex_customer_missing EXCEPTION;
    ex_room_missing EXCEPTION;
    ex_room_unavailable EXCEPTION;

BEGIN
    SAVEPOINT add_reservation_start;

    -- Validate reservation dates
    IF p_check_in IS NULL
       OR p_check_out IS NULL
       OR p_check_out <= p_check_in THEN
        RAISE ex_invalid_dates;
    END IF;

    -- Validate number of guests
    IF p_guests IS NULL OR p_guests <= 0 THEN
        RAISE ex_invalid_guests;
    END IF;

    -- Check whether customer exists
    BEGIN
        SELECT CUSTOMER_ID
        INTO v_customer_id
        FROM CUSTOMERS
        WHERE CUSTOMER_ID = p_customer_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE ex_customer_missing;
    END;

    -- Check whether room exists
    BEGIN
        SELECT ROOM_STATUS
        INTO v_room_status
        FROM ROOMS
        WHERE ROOM_ID = p_room_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE ex_room_missing;
    END;

    -- Do not book rooms under maintenance
    IF v_room_status = 'MAINTENANCE' THEN
        RAISE ex_room_unavailable;
    END IF;

    -- Check for overlapping pending or confirmed reservations
    SELECT COUNT(*)
    INTO v_conflicts
    FROM RESERVATIONS
    WHERE ROOM_ID = p_room_id
      AND RESERVATION_STATUS IN ('PENDING', 'CONFIRMED')
      AND CHECK_IN_DATE < p_check_out
      AND CHECK_OUT_DATE > p_check_in;

    IF v_conflicts > 0 THEN
        RAISE ex_room_unavailable;
    END IF;

    -- Insert the reservation
    INSERT INTO RESERVATIONS (
        CUSTOMER_ID,
        ROOM_ID,
        CHECK_IN_DATE,
        CHECK_OUT_DATE,
        BOOKING_DATE,
        RESERVATION_STATUS,
        NUMBER_OF_GUESTS
    )
    VALUES (
        p_customer_id,
        p_room_id,
        p_check_in,
        p_check_out,
        SYSDATE,
        'PENDING',
        p_guests
    )
    RETURNING RESERVATION_ID INTO p_reservation_id;

    DBMS_OUTPUT.PUT_LINE(
        'Reservation created successfully. ID: '
        || p_reservation_id
    );

EXCEPTION
    WHEN ex_invalid_dates THEN
        ROLLBACK TO add_reservation_start;
        RAISE_APPLICATION_ERROR(
            -20001,
            'Invalid dates: check-out must be after check-in.'
        );

    WHEN ex_invalid_guests THEN
        ROLLBACK TO add_reservation_start;
        RAISE_APPLICATION_ERROR(
            -20002,
            'Invalid number of guests.'
        );

    WHEN ex_customer_missing THEN
        ROLLBACK TO add_reservation_start;
        RAISE_APPLICATION_ERROR(
            -20003,
            'Customer does not exist.'
        );

    WHEN ex_room_missing THEN
        ROLLBACK TO add_reservation_start;
        RAISE_APPLICATION_ERROR(
            -20004,
            'Room does not exist.'
        );

    WHEN ex_room_unavailable THEN
        ROLLBACK TO add_reservation_start;
        RAISE_APPLICATION_ERROR(
            -20005,
            'Room is unavailable for the selected dates.'
        );

    WHEN OTHERS THEN
        ROLLBACK TO add_reservation_start;
        RAISE_APPLICATION_ERROR(
            -20099,
            'Reservation error: ' || SQLERRM
        );
END ADD_RESERVATION;
/


    
   
