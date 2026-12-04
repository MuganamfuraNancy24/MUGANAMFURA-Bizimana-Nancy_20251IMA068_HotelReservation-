
-- Name: Muganamfura Bizimana Nancy
-- Student ID: 20251IMA068
-- Group: Individual Project
-- Project: Hotel Reservation and Booking Management System
-- Script: 03_get_room_price.sql

CREATE OR REPLACE FUNCTION GET_ROOM_PRICE (
    p_room_id IN ROOMS.ROOM_ID%TYPE
)
RETURN ROOM_TYPES.PRICE_PER_NIGHT%TYPE
AS
    v_price ROOM_TYPES.PRICE_PER_NIGHT%TYPE;
BEGIN
    SELECT RT.PRICE_PER_NIGHT
    INTO v_price
    FROM ROOMS R
    JOIN ROOM_TYPES RT
        ON R.ROOM_TYPE_ID = RT.ROOM_TYPE_ID
    WHERE R.ROOM_ID = p_room_id;

    RETURN v_price;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Room does not exist.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20049,
            'Room price lookup error: ' || SQLERRM
        );
END GET_ROOM_PRICE;
/
