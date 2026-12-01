/*
    Script: 09_cascade_tests.sql
    Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
    Student: Ishimwe Ntwari Dylan
    Student ID: 29764
    Group: I

    Purpose: Test ON DELETE CASCADE, SET NULL and NO ACTION.
*/

SET SERVEROUTPUT ON;

-- Test 1: ON DELETE CASCADE
BEGIN
    INSERT INTO rainfall_period
    (rainfall_date, version, metadata_id)
    VALUES (DATE '2099-01-01', 'final', 1);

    INSERT INTO rainfall_observation
    (adm_id, rainfall_date)
    VALUES (900110, DATE '2099-01-01');

    DELETE FROM rainfall_period
    WHERE rainfall_date = DATE '2099-01-01';

    IF SQL%ROWCOUNT = 1 THEN
        DECLARE
            v_count NUMBER;
        BEGIN
            SELECT COUNT(*) INTO v_count
            FROM rainfall_observation
            WHERE rainfall_date = DATE '2099-01-01';

            IF v_count = 0 THEN
                DBMS_OUTPUT.PUT_LINE('PASS: ON DELETE CASCADE worked.');
            ELSE
                DBMS_OUTPUT.PUT_LINE('FAIL: Child observation still exists.');
            END IF;
        END;
    END IF;
END;
/

-- Test 2: ON DELETE SET NULL
BEGIN
    INSERT INTO dataset_metadata
    (metadata_id, esa_source, esa_processed)
    VALUES (9999999996, 'SETNULL_TEST', DATE '2099-01-02');

    INSERT INTO rainfall_period
    (rainfall_date, version, metadata_id)
    VALUES (DATE '2099-01-02', 'final', 9999999996);

    DELETE FROM dataset_metadata
    WHERE metadata_id = 9999999996;

    DECLARE
        v_metadata_id NUMBER;
    BEGIN
        SELECT metadata_id INTO v_metadata_id
        FROM rainfall_period
        WHERE rainfall_date = DATE '2099-01-02';

        IF v_metadata_id IS NULL THEN
            DBMS_OUTPUT.PUT_LINE('PASS: ON DELETE SET NULL worked.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('FAIL: Metadata reference was not cleared.');
        END IF;
    END;
END;
/

-- Test 3: NO ACTION
BEGIN
    DELETE FROM administrative_area
    WHERE adm_id = 900110;

    DBMS_OUTPUT.PUT_LINE('FAIL: Referenced area was deleted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2292 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: NO ACTION prevented parent deletion.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
        END IF;
END;
/

ROLLBACK;
