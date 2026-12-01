/*
    Script: 08_constraint_tests.sql
    Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
    Student: Ishimwe Ntwari Dylan
    Student ID: 29764
    Group: I

    Purpose: Test database constraints.
*/

SET SERVEROUTPUT ON;

-- Test 1: Duplicate primary key
BEGIN
    INSERT INTO administrative_area
    (adm_id, adm_level, pcode, n_pixels)
    VALUES (900110, 1, 'TEST', 10);

    DBMS_OUTPUT.PUT_LINE('ERROR: Duplicate primary key was accepted.');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('PASS: Duplicate primary key rejected.');
END;
/

-- Test 2: Invalid foreign key
BEGIN
    INSERT INTO rainfall_observation
    (adm_id, rainfall_date)
    VALUES (9999999999, DATE '2099-01-01');

    DBMS_OUTPUT.PUT_LINE('ERROR: Invalid foreign key was accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2291 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: Invalid foreign key rejected.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
        END IF;
END;
/

-- Test 3: NOT NULL constraint
BEGIN
    INSERT INTO administrative_area
    (adm_id, adm_level, pcode, n_pixels)
    VALUES (9999999998, 1, NULL, 10);

    DBMS_OUTPUT.PUT_LINE('ERROR: NULL value was accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -1400 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: NOT NULL constraint enforced.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
        END IF;
END;
/

-- Test 4: Unique index
BEGIN
    INSERT INTO dataset_metadata
    (metadata_id, esa_source, esa_processed)
    VALUES (2, 'hdx', DATE '2026-04-08');

    DBMS_OUTPUT.PUT_LINE('ERROR: Duplicate unique value was accepted.');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('PASS: Unique constraint enforced.');
END;
/

-- Test 5: CHECK constraint
BEGIN
    INSERT INTO administrative_area
    (adm_id, adm_level, pcode, n_pixels)
    VALUES (9999999997, 5, 'TEST', 10);

    DBMS_OUTPUT.PUT_LINE('ERROR: Invalid CHECK value was accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2290 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: CHECK constraint enforced.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
        END IF;
END;
/

ROLLBACK;
