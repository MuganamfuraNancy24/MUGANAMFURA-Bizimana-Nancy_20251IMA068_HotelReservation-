
CREATE OR REPLACE TRIGGER TRG_PREVENT_ROOM_OVERLAP
FOR INSERT OR UPDATE OF room_id, check_in_date, check_out_date, reservation_status
ON RESERVATIONS
COMPOUND TRIGGER

    TYPE t_reservation_record IS RECORD (
        reservation_id RESERVATIONS.reservation_id%TYPE,
        room_id        RESERVATIONS.room_id%TYPE,
        check_in_date  RESERVATIONS.check_in_date%TYPE,
        check_out_date RESERVATIONS.check_out_date%TYPE,
        reservation_status RESERVATIONS.reservation_status%TYPE
    );

    TYPE t_reservation_table IS TABLE OF t_reservation_record
        INDEX BY PLS_INTEGER;

    g_reservations t_reservation_table;
    g_count PLS_INTEGER := 0;

    AFTER EACH ROW IS
    BEGIN
        g_count := g_count + 1;

        g_reservations(g_count).reservation_id := :NEW.reservation_id;
        g_reservations(g_count).room_id := :NEW.room_id;
        g_reservations(g_count).check_in_date := :NEW.check_in_date;
        g_reservations(g_count).check_out_date := :NEW.check_out_date;
        g_reservations(g_count).reservation_status := :NEW.reservation_status;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
        v_count NUMBER;
    BEGIN
        FOR i IN 1 .. g_count LOOP

            IF g_reservations(i).reservation_status
                IN ('PENDING', 'CONFIRMED') THEN

                SELECT COUNT(*)
                INTO v_count
                FROM RESERVATIONS
                WHERE room_id = g_reservations(i).room_id
                  AND reservation_status IN ('PENDING', 'CONFIRMED')
                  AND reservation_id <> g_reservations(i).reservation_id
                  AND check_in_date < g_reservations(i).check_out_date
                  AND check_out_date > g_reservations(i).check_in_date;

                IF v_count > 0 THEN
                    RAISE_APPLICATION_ERROR(
                        -20001,
                        'This room is already reserved for the selected dates.'
                    );
                END IF;

            END IF;

        END LOOP;
    END AFTER STATEMENT;

END TRG_PREVENT_ROOM_OVERLAP;
/
