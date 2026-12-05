CREATE OR REPLACE TRIGGER TRG_EMPLOYEE_DELETE_RULE
BEFORE DELETE ON EMPLOYEES
FOR EACH ROW
DECLARE
    V_RESULT VARCHAR2(20);
BEGIN
    V_RESULT := IS_FORBIDDEN_DAY(SYSDATE);

    IF V_RESULT = 'FORBIDDEN' THEN
        LOG_DML_ATTEMPT(
            'EMPLOYEES',
            'DELETE',
            'DENIED',
            'Delete blocked: weekdays and public holidays are restricted'
        );

        RAISE_APPLICATION_ERROR(
            -20012,
            'DELETE DENIED: Employees cannot delete records on weekdays or public holidays.'
        );
    ELSE
        LOG_DML_ATTEMPT(
            'EMPLOYEES',
            'DELETE',
            'ALLOWED',
            'Delete permitted'
        );
    END IF;
END;
/
