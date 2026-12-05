CREATE OR REPLACE TRIGGER TRG_EMPLOYEE_INSERT_RULE
BEFORE INSERT ON EMPLOYEES
FOR EACH ROW
DECLARE
    V_RESULT VARCHAR2(20);
BEGIN
    V_RESULT := IS_FORBIDDEN_DAY(SYSDATE);

    IF V_RESULT = 'FORBIDDEN' THEN
        LOG_DML_ATTEMPT(
            'EMPLOYEES',
            'INSERT',
            'DENIED',
            'Insert blocked: weekdays and public holidays are restricted'
        );

        RAISE_APPLICATION_ERROR(
            -20010,
            'INSERT DENIED: Employees cannot insert records on weekdays or public holidays.'
        );
    ELSE
        LOG_DML_ATTEMPT(
            'EMPLOYEES',
            'INSERT',
            'ALLOWED',
            'Insert permitted'
        );
    END IF;
END;




