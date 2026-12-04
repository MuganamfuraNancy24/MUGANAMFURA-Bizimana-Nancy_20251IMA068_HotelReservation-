

CREATE OR REPLACE PACKAGE BODY PKG_HOTEL_MANAGEMENT AS
    PROCEDURE VALIDATE_RESERVATION (
        p_reservation_id IN RESERVATIONS.RESERVATION_ID%TYPE
    )
    IS
        v_id RESERVATIONS.RESERVATION_ID%TYPE;
    BEGIN
        SELECT RESERVATION_ID
        INTO v_id
        FROM RESERVATIONS
        WHERE RESERVATION_ID = p_reservation_id;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20061,
                'Reservation does not exist.'
            );
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20069,
                'Reservation validation error: ' || SQLERRM
            );
    END VALIDATE_RESERVATION;



    PROCEDURE DISPLAY_RESERVATIONS IS
    BEGIN
        FOR r IN (
            SELECT reservation_id,
                   customer_id,
                   room_id,
                   check_in_date,
                   check_out_date,
                   reservation_status
            FROM RESERVATIONS
            ORDER BY reservation_id
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(
                'Reservation: ' || r.reservation_id ||
                ' | Customer: ' || r.customer_id ||
                ' | Room: ' || r.room_id ||
                ' | Status: ' || r.reservation_status
            );
        END LOOP;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20070,
                'Error displaying reservations: ' || SQLERRM
            );
    END DISPLAY_RESERVATIONS;


    -- PUBLIC FUNCTION
    FUNCTION COUNT_RESERVATIONS
    RETURN NUMBER IS
        v_total RESERVATIONS.RESERVATION_ID%TYPE;
    BEGIN
        SELECT COUNT(*)
        INTO v_total
        FROM RESERVATIONS;

        RETURN v_total;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20071,
                'Error counting reservations: ' || SQLERRM
            );
    END COUNT_RESERVATIONS;


    -- PUBLIC FUNCTION
    FUNCTION CALCULATE_RESERVATION_COST(
        p_reservation_id IN NUMBER
    )
    RETURN NUMBER IS
        v_cost NUMBER;
    BEGIN
        IF p_reservation_id IS NULL OR p_reservation_id <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20062,
                'Reservation ID must be positive.'
            );
        END IF;

        -- Call the private helper procedure.
        VALIDATE_RESERVATION(p_reservation_id);

        SELECT (r.check_out_date - r.check_in_date)
               * rt.price_per_night
        INTO v_cost
        FROM RESERVATIONS r
        JOIN ROOMS rm
            ON r.room_id = rm.room_id
        JOIN ROOM_TYPES rt
            ON rm.room_type_id = rt.room_type_id
        WHERE r.reservation_id = p_reservation_id;

        RETURN v_cost;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END CALCULATE_RESERVATION_COST;

END PKG_HOTEL_MANAGEMENT;
/
