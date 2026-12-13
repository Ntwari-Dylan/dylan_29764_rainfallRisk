
-- Name: Ishimwe Ntwari Dylan
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
-- Phase VI: Autonomous Audit Logging Procedure

CREATE OR REPLACE PROCEDURE pr_log_rainfall_audit (
    p_table_name IN VARCHAR2,
    p_operation  IN VARCHAR2,
    p_result     IN VARCHAR2,
    p_details    IN VARCHAR2 DEFAULT NULL
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO RAINFALL_AUDIT_LOG (
        DB_USERNAME,
        ACTION_DATE,
        TABLE_NAME,
        OPERATION,
        RESULT,
        DETAILS
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        UPPER(p_table_name),
        UPPER(p_operation),
        UPPER(p_result),
        p_details
    );

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/
