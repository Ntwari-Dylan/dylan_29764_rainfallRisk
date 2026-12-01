/*
    Script: 06_clean.sql
    Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
    Student: Ishimwe Ntwari Dylan
    Student ID: 29764
    Group: I

    Purpose: Clean and validate imported staging data.
*/

-- Remove unwanted spaces from text fields
UPDATE rainfall_staging
SET
    rainfall_date = TRIM(rainfall_date),
    adm_level = TRIM(adm_level),
    adm_id = TRIM(adm_id),
    pcode = TRIM(pcode),
    n_pixels = TRIM(n_pixels),
    version = LOWER(TRIM(version)),
    esa_source = UPPER(TRIM(esa_source)),
    esa_processed = TRIM(esa_processed);

-- Check total staging records
SELECT COUNT(*) AS total_staging_records
FROM rainfall_staging;

-- Check for duplicate observations
SELECT COUNT(*) AS duplicate_groups
FROM (
    SELECT adm_id, rainfall_date
    FROM rainfall_staging
    GROUP BY adm_id, rainfall_date
    HAVING COUNT(*) > 1
);

-- Check missing rainfall values
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN rfh IS NULL THEN 1 ELSE 0 END) AS missing_rfh,
    SUM(CASE WHEN r1h IS NULL THEN 1 ELSE 0 END) AS missing_r1h,
    SUM(CASE WHEN r3h IS NULL THEN 1 ELSE 0 END) AS missing_r3h
FROM rainfall_staging;

COMMIT;
