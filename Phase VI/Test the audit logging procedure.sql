BEGIN
    LOG_DML_ATTEMPT(
        'RESERVATIONS',
        'INSERT',
        'ALLOWED',
        'Testing the audit logging procedure'
    );
END;
/


SELECT AUDIT_ID,
       DB_USERNAME,
       TABLE_NAME,
       OPERATION,
       RESULT,
       DETAILS
FROM DML_AUDIT_LOG
ORDER BY AUDIT_ID;
