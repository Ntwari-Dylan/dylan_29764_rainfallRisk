
/*
    Script: 11_execution_plans.sql
    Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
    Student: Ishimwe Ntwari Dylan
    Student ID: 29764
    Group: I

    Purpose: Compare execution plans for indexed and non-indexed queries.
*/

-- Enable execution plan output
SET LINESIZE 200;
SET PAGESIZE 100;

-- TEST 1: Query using a date filter
-- The composite index IDX_OBS_DATE_AREA begins with rainfall_date.

EXPLAIN PLAN SET STATEMENT_ID = 'BEFORE_INDEX' FOR
SELECT *
FROM rainfall_observation
WHERE TRUNC(rainfall_date) = DATE '2020-08-01';

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY(
    NULL,
    'BEFORE_INDEX',
    'BASIC +COST +PREDICATE'
));


-- TEST 2: Query using the indexed date column directly

EXPLAIN PLAN SET STATEMENT_ID = 'AFTER_INDEX' FOR
SELECT *
FROM rainfall_observation
WHERE rainfall_date = DATE '2020-08-01';

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY(
    NULL,
    'AFTER_INDEX',
    'BASIC +COST +PREDICATE'
));


-- TEST 3: Query using both columns of the composite index

EXPLAIN PLAN SET STATEMENT_ID = 'COMPOSITE_INDEX' FOR
SELECT *
FROM rainfall_observation
WHERE rainfall_date = DATE '2020-08-01'
AND adm_id = 1011452;

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY(
    NULL,
    'COMPOSITE_INDEX',
    'BASIC +COST +PREDICATE'
));

-- End of execution plan tests
