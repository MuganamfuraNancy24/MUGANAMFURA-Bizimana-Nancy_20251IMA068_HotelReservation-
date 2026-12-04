
-- Name: Muganamfura Bizimana Nancy
-- Student ID: 20251IMA068
-- Group: Individual Project
-- Project: Hotel Reservation and Booking Management System
-- Script: 03_update_reservation_status.sql

CREATE OR REPLACE PROCEDURE UPDATE_RESERVATION_STATUS (
    p_reservation_id IN RESERVATIONS.RESERVATION_ID%TYPE,
    p_new_status IN OUT RESERVATIONS.RESERVATION_STATUS%TYPE
)
AS
    v_old_status RESERVATIONS.RESERVATION_STATUS%TYPE;
    ex_invalid_status EXCEPTION;
    ex_reservation_missing EXCEPTION;
BEGIN
    SAVEPOINT update_status_start;

    -- Validate the new status
    p_new_status := UPPER(TRIM(p_new_status));

    IF p_new_status NOT IN (
        'PENDING',
        'CONFIRMED',
        'CANCELLED',
        'COMPLETED'
    ) THEN
        RAISE ex_invalid_status;
    END IF;

    -- Check whether the reservation exists
    BEGIN
        SELECT RESERVATION_STATUS
        INTO v_old_status
        FROM RESERVATIONS
        WHERE RESERVATION_ID = p_reservation_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE ex_reservation_missing;
    END;

    -- Update reservation status
    UPDATE RESERVATIONS
    SET RESERVATION_STATUS = p_new_status
    WHERE RESERVATION_ID = p_reservation_id;

    IF SQL%ROWCOUNT = 1 THEN
        COMMIT;

        DBMS_OUTPUT.PUT_LINE(
            'Reservation status updated successfully.'
        );
        DBMS_OUTPUT.PUT_LINE(
            'Old status: ' || v_old_status
        );
        DBMS_OUTPUT.PUT_LINE(
            'New status: ' || p_new_status
        );
    END IF;

EXCEPTION
    WHEN ex_invalid_status THEN
        ROLLBACK TO update_status_start;
        RAISE_APPLICATION_ERROR(
            -20011,
            'Invalid status. Use PENDING, CONFIRMED, CANCELLED or COMPLETED.'
        );

    WHEN ex_reservation_missing THEN
        ROLLBACK TO update_status_start;
        RAISE_APPLICATION_ERROR(
            -20012,
            'Reservation does not exist.'
        );

    WHEN OTHERS THEN
        ROLLBACK TO update_status_start;
        RAISE_APPLICATION_ERROR(
            -20019,
            'Update error: ' || SQLERRM
        );
END UPDATE_RESERVATION_STATUS;
/
