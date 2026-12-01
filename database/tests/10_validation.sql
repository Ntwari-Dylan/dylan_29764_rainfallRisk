/*
    Script: 10_validation.sql
    Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
    Student: Ishimwe Ntwari Dylan
    Student ID: 29764
    Group: I

    Purpose: Final database validation.
*/

-- 1. Verify table row counts
SELECT 'DATASET_METADATA' AS table_name, COUNT(*) AS total_rows
FROM dataset_metadata
UNION ALL
SELECT 'ADMINISTRATIVE_AREA', COUNT(*)
FROM administrative_area
UNION ALL
SELECT 'RAINFALL_PERIOD', COUNT(*)
FROM rainfall_period
UNION ALL
SELECT 'RAINFALL_OBSERVATION', COUNT(*)
FROM rainfall_observation;

-- 2. Check for orphan observations
SELECT COUNT(*) AS orphan_area_records
FROM rainfall_observation o
WHERE NOT EXISTS (
    SELECT 1
    FROM administrative_area a
    WHERE a.adm_id = o.adm_id
);

SELECT COUNT(*) AS orphan_period_records
FROM rainfall_observation o
WHERE NOT EXISTS (
    SELECT 1
    FROM rainfall_period p
    WHERE p.rainfall_date = o.rainfall_date
);

-- 3. Check constraint status
SELECT constraint_name, constraint_type, status, validated
FROM user_constraints
WHERE table_name IN (
    'DATASET_METADATA',
    'ADMINISTRATIVE_AREA',
    'RAINFALL_PERIOD',
    'RAINFALL_OBSERVATION'
)
ORDER BY table_name, constraint_name;

-- 4. Check index status
SELECT index_name, table_name, status, tablespace_name
FROM user_indexes
ORDER BY table_name, index_name;

-- 5. Test reporting view
SELECT *
FROM vw_rainfall_reporting
WHERE ROWNUM <= 5;

-- 6. Test summary view
SELECT *
FROM vw_rainfall_summary
WHERE ROWNUM <= 5;

-- 7. Test protected view
SELECT *
FROM vw_rainfall_protected
WHERE ROWNUM <= 5;

-- 8. Test GROUP BY query
SELECT version, COUNT(*) AS period_count
FROM rainfall_period
GROUP BY version;

-- 9. Test subquery
SELECT COUNT(*) AS observations_above_average
FROM rainfall_observation
WHERE rfh > (
    SELECT AVG(rfh)
    FROM rainfall_observation
);

COMMIT;
