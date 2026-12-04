

SET SERVEROUTPUT ON;

-- Test 1: Count all reservations
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Total reservations: ' || COUNT_RESERVATIONS()
    );
END;
/
