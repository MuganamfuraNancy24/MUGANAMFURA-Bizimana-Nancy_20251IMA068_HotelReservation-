-- =============================================
-- Phase III: Database Verification
-- Student: Nancy
-- Student ID: 20251IMA068
-- Group: B
-- Project: Hotel Reservation and Booking Management System
-- =============================================

-- 1. Verify current container
SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS current_container
FROM dual;

-- 2. Verify tablespaces
SELECT tablespace_name, status, contents
FROM dba_tablespaces
ORDER BY tablespace_name;

-- 3. Verify administrator
SELECT username, account_status,
       default_tablespace, temporary_tablespace
FROM dba_users
WHERE username = 'NANCY_ADMIN';

-- 4. Verify DBA role
SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee = 'NANCY_ADMIN';

-- 5. Verify tablespace quotas
SELECT username, tablespace_name, max_bytes
FROM dba_ts_quotas
WHERE username = 'NANCY_ADMIN';

-- 6. Verify archive log mode
SELECT log_mode FROM v$database;