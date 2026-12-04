

SET SERVEROUTPUT ON;

-- Test 1: Valid reservation
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Test 1 - Reservation 2 cost: ' ||
        CALCULATE_RESERVATION_COST(2) || ' RWF'
    );
END;
/

-- Test 2: Invalid reservation ID
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        CALCULATE_RESERVATION_COST(99999)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 2 - Expected an error');
        DBMS_OUTPUT.PUT_LINE('Test 2 - Actual: ' || SQLERRM);
END;
/
