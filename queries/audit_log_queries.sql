-- Name: Ishimwe Ntwari Dylan
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
-- Phase VI: Audit Log Queries

-- View all audit records
SELECT *
FROM RAINFALL_AUDIT_LOG
ORDER BY ACTION_DATE DESC;

-- Count allowed and denied operations
SELECT RESULT, COUNT(*) AS TOTAL
FROM RAINFALL_AUDIT_LOG
GROUP BY RESULT;

-- View denied operations
SELECT *
FROM RAINFALL_AUDIT_LOG
WHERE RESULT = 'DENIED'
ORDER BY ACTION_DATE DESC;
