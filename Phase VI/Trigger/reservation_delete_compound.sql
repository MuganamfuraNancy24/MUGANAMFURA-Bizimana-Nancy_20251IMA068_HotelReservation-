

CREATE OR REPLACE TRIGGER TRG_RESERVATION_DELETE_COMPOUND
FOR DELETE ON RESERVATIONS
COMPOUND TRIGGER

    BEFORE STATEMENT IS
    BEGIN
        IF IS_FORBIDDEN_DAY(SYSDATE) = 'FORBIDDEN' THEN

            LOG_DML_ATTEMPT(
                'RESERVATIONS',
                'DELETE',
                'DENIED',
                'Delete blocked: weekdays and public holidays are restricted'
            );

            RAISE_APPLICATION_ERROR(
                -20020,
                'DELETE DENIED: Weekdays and public holidays are restricted.'
            );

        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        LOG_DML_ATTEMPT(
            'RESERVATIONS',
            'DELETE',
            'ALLOWED',
            'Delete permitted by compound trigger'
        );
    END AFTER STATEMENT;

END TRG_RESERVATION_DELETE_COMPOUND;
/

SELECT OBJECT_NAME, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'TRG_RESERVATION_DELETE_COMPOUND'
  AND OBJECT_TYPE = 'TRIGGER';

SELECT TRIGGER_NAME, STATUS, TRIGGER_TYPE, TABLE_NAME
FROM USER_TRIGGERS
WHERE TRIGGER_NAME = 'TRG_RESERVATION_DELETE_COMPOUND';
```
