/*
    Script: 07_load_tables.sql
    Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
    Student: Ishimwe Ntwari Dylan
    Student ID: 29764
    Group: I

    Purpose: Load cleaned staging data into normalized tables.
*/

-- 1. Load dataset metadata (parent table)
INSERT INTO dataset_metadata (
    metadata_id,
    esa_source,
    esa_processed
)
VALUES (
    1,
    'HDX',
    TO_DATE('2026-04-08', 'YYYY-MM-DD')
);

-- 2. Load administrative areas (parent table)
INSERT INTO administrative_area (
    adm_id,
    adm_level,
    pcode,
    n_pixels
)
SELECT DISTINCT
    TO_NUMBER(TRIM(adm_id)),
    TO_NUMBER(TRIM(adm_level)),
    TRIM(pcode),
    TO_NUMBER(TRIM(n_pixels))
FROM rainfall_staging;

-- 3. Load rainfall periods (parent table)
INSERT INTO rainfall_period (
    rainfall_date,
    version,
    metadata_id
)
SELECT DISTINCT
    TO_DATE(TRIM(rainfall_date), 'YYYY-MM-DD'),
    LOWER(TRIM(version)),
    1
FROM rainfall_staging;

-- 4. Load rainfall observations (child table)
INSERT INTO rainfall_observation (
    adm_id,
    rainfall_date,
    rfh,
    rfh_avg,
    r1h,
    r1h_avg,
    r3h,
    r3h_avg,
    rfq,
    r1q,
    r3q
)
SELECT
    TO_NUMBER(TRIM(adm_id)),
    TO_DATE(TRIM(rainfall_date), 'YYYY-MM-DD'),
    TO_NUMBER(NULLIF(TRIM(rfh), '')),
    TO_NUMBER(NULLIF(TRIM(rfh_avg), '')),
    TO_NUMBER(NULLIF(TRIM(r1h), '')),
    TO_NUMBER(NULLIF(TRIM(r1h_avg), '')),
    TO_NUMBER(NULLIF(TRIM(r3h), '')),
    TO_NUMBER(NULLIF(TRIM(r3h_avg), '')),
    TO_NUMBER(NULLIF(TRIM(rfq), '')),
    TO_NUMBER(NULLIF(TRIM(r1q), '')),
    TO_NUMBER(NULLIF(TRIM(r3q), ''))
FROM rainfall_staging;

COMMIT;

-- 5. Verify loaded record counts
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
