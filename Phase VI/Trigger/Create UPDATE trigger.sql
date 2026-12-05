CREATE OR REPLACE TRIGGER TRG_EMPLOYEE_UPDATE_RULE
BEFORE UPDATE ON EMPLOYEES
FOR EACH ROW
DECLARE
    V_RESULT VARCHAR2(20);
BEGIN
    V_RESULT := IS_FORBIDDEN_DAY(SYSDATE);

    IF V_RESULT = 'FORBIDDEN' THEN
        LOG_DML_ATTEMPT(
            'EMPLOYEES',
            'UPDATE',
            'DENIED',
            'Update blocked: weekdays and public holidays are restricted'
        );

        RAISE_APPLICATION_ERROR(
            -20011,
            'UPDATE DENIED: Employees cannot update records on weekdays or public holidays.'
        );
    ELSE
        LOG_DML_ATTEMPT(
            'EMPLOYEES',
            'UPDATE',
            'ALLOWED',
            'Update permitted'
        );
    END IF;
END;
/
/
