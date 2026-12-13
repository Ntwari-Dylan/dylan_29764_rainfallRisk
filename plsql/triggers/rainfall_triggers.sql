
-- Name: Ishimwe Ntwari Dylan
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
-- Phase VI: Restriction and Audit Triggers

-- ADMINISTRATIVE_AREA
CREATE OR REPLACE TRIGGER trg_admin_area_restrict
BEFORE INSERT OR UPDATE OR DELETE ON ADMINISTRATIVE_AREA
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN
        pr_log_rainfall_audit(
            'ADMINISTRATIVE_AREA', v_operation, 'DENIED',
            'Operation blocked on a weekday or public holiday.'
        );
        RAISE_APPLICATION_ERROR(-20001,
            'Operation denied: employees cannot modify data on weekdays or public holidays.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_admin_area_audit
AFTER INSERT OR UPDATE OR DELETE ON ADMINISTRATIVE_AREA
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    pr_log_rainfall_audit(
        'ADMINISTRATIVE_AREA', v_operation, 'ALLOWED',
        'Operation completed successfully.'
    );
END;
/

-- DATASET_METADATA
CREATE OR REPLACE TRIGGER trg_metadata_restrict
BEFORE INSERT OR UPDATE OR DELETE ON DATASET_METADATA
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN
        pr_log_rainfall_audit(
            'DATASET_METADATA', v_operation, 'DENIED',
            'Operation blocked on a weekday or public holiday.'
        );
        RAISE_APPLICATION_ERROR(-20002,
            'Operation denied: employees cannot modify data on weekdays or public holidays.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_metadata_audit
AFTER INSERT OR UPDATE OR DELETE ON DATASET_METADATA
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    pr_log_rainfall_audit(
        'DATASET_METADATA', v_operation, 'ALLOWED',
        'Operation completed successfully.'
    );
END;
/

-- RAINFALL_PERIOD
CREATE OR REPLACE TRIGGER trg_period_restrict
BEFORE INSERT OR UPDATE OR DELETE ON RAINFALL_PERIOD
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN
        pr_log_rainfall_audit(
            'RAINFALL_PERIOD', v_operation, 'DENIED',
            'Operation blocked on a weekday or public holiday.'
        );
        RAISE_APPLICATION_ERROR(-20003,
            'Operation denied: employees cannot modify data on weekdays or public holidays.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_period_audit
AFTER INSERT OR UPDATE OR DELETE ON RAINFALL_PERIOD
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    pr_log_rainfall_audit(
        'RAINFALL_PERIOD', v_operation, 'ALLOWED',
        'Operation completed successfully.'
    );
END;
/

-- RAINFALL_STAGING
CREATE OR REPLACE TRIGGER trg_staging_restrict
BEFORE INSERT OR UPDATE OR DELETE ON RAINFALL_STAGING
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN
        pr_log_rainfall_audit(
            'RAINFALL_STAGING', v_operation, 'DENIED',
            'Operation blocked on a weekday or public holiday.'
        );
        RAISE_APPLICATION_ERROR(-20004,
            'Operation denied: employees cannot modify data on weekdays or public holidays.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_staging_audit
AFTER INSERT OR UPDATE OR DELETE ON RAINFALL_STAGING
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    pr_log_rainfall_audit(
        'RAINFALL_STAGING', v_operation, 'ALLOWED',
        'Operation completed successfully.'
    );
END;
/

-- RAINFALL_OBSERVATION COMPOUND TRIGGER
CREATE OR REPLACE TRIGGER trg_observation_compound
FOR INSERT OR UPDATE OR DELETE ON RAINFALL_OBSERVATION
COMPOUND TRIGGER

    v_operation VARCHAR2(10);
    v_row_count NUMBER := 0;

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            v_operation := 'INSERT';
        ELSIF UPDATING THEN
            v_operation := 'UPDATE';
        ELSE
            v_operation := 'DELETE';
        END IF;

        IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN
            pr_log_rainfall_audit(
                'RAINFALL_OBSERVATION',
                v_operation,
                'DENIED',
                'Operation blocked on a weekday or public holiday.'
            );

            RAISE_APPLICATION_ERROR(-20005,
                'Operation denied: employees cannot modify data on weekdays or public holidays.');
        END IF;
    END BEFORE STATEMENT;

    AFTER EACH ROW IS
    BEGIN
        v_row_count := v_row_count + 1;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
    BEGIN
        pr_log_rainfall_audit(
            'RAINFALL_OBSERVATION',
            v_operation,
            'ALLOWED',
            'Successfully processed rows: ' || v_row_count
        );
    END AFTER STATEMENT;

END trg_observation_compound;
/
