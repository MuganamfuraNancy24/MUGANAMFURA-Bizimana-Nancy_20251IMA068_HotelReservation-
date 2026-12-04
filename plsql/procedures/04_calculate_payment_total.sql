
-- Name: Muganamfura Bizimana Nancy
-- Student ID: 20251IMA068
-- Group: Individual Project
-- Project: Hotel Reservation and Booking Management System
-- Script: 04_calculate_payment_total.sql

CREATE OR REPLACE PROCEDURE CALCULATE_PAYMENT_TOTAL (
    p_reservation_id IN RESERVATIONS.RESERVATION_ID%TYPE,
    p_total_paid OUT PAYMENTS.AMOUNT%TYPE
)
AS
    v_reservation_id RESERVATIONS.RESERVATION_ID%TYPE;
BEGIN
    -- Check whether the reservation exists
    SELECT RESERVATION_ID
    INTO v_reservation_id
    FROM RESERVATIONS
    WHERE RESERVATION_ID = p_reservation_id;

    -- Calculate the total successful payments
    SELECT NVL(SUM(AMOUNT), 0)
    INTO p_total_paid
    FROM PAYMENTS
    WHERE RESERVATION_ID = p_reservation_id
      AND PAYMENT_STATUS = 'PAID';

    DBMS_OUTPUT.PUT_LINE(
        'Total paid for reservation '
        || p_reservation_id || ': '
        || p_total_paid || ' RWF'
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20021,
            'Reservation does not exist.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20029,
            'Payment calculation error: ' || SQLERRM
        );
END CALCULATE_PAYMENT_TOTAL;
/
