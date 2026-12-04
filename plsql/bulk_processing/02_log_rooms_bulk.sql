
-- Name: Muganamfura Bizimana Nancy
-- Student ID: 20251IMA068
-- Group: Individual Project
-- Project: Hotel Reservation and Booking Management System
-- Script: 02_log_rooms_bulk.sql

CREATE OR REPLACE PROCEDURE LOG_ROOMS_BULK
AS
    TYPE room_id_array IS TABLE OF ROOMS.ROOM_ID%TYPE;

    v_room_ids room_id_array;
    v_rows_inserted NUMBER;

BEGIN
    SAVEPOINT before_bulk_log;

    SELECT ROOM_ID
    BULK COLLECT INTO v_room_ids
    FROM ROOMS
    ORDER BY ROOM_ID;

    IF v_room_ids.COUNT > 0 THEN

        FORALL i IN 1..v_room_ids.COUNT
            INSERT INTO ROOM_BULK_LOG (ROOM_ID)
            VALUES (v_room_ids(i));

        v_rows_inserted := SQL%ROWCOUNT;

    ELSE
        v_rows_inserted := 0;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'Rooms logged: ' || v_rows_inserted
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO before_bulk_log;

        RAISE_APPLICATION_ERROR(
            -20091,
            'Bulk logging failed: ' || SQLERRM
        );
END LOG_ROOMS_BULK;
/
