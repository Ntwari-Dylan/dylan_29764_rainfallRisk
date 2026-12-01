/*
    Script: 01_pr_update_rainfall.sql
    Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
    Student: Ishimwe Ntwari Dylan
    Student ID: 29764
    Group: I

    Purpose: Update an existing rainfall observation and return its old value.
*/

CREATE OR REPLACE PROCEDURE pr_update_rainfall (
    p_adm_id       IN  rainfall_observation.adm_id%TYPE,
    p_rainfall_date IN rainfall_observation.rainfall_date%TYPE,
    p_new_rfh      IN  rainfall_observation.rfh%TYPE,
    p_old_rfh      OUT rainfall_observation.rfh%TYPE,
    p_message      IN OUT VARCHAR2
)
AS
BEGIN
    IF p_new_rfh IS NULL OR p_new_rfh < 0 THEN
        p_message := 'Rainfall value must be zero or greater.';
        RAISE_APPLICATION_ERROR(-20001, p_message);
    END IF;

    SELECT rfh
    INTO p_old_rfh
    FROM rainfall_observation
    WHERE adm_id = p_adm_id
      AND rainfall_date = p_rainfall_date
    FOR UPDATE;

    UPDATE rainfall_observation
    SET rfh = p_new_rfh
    WHERE adm_id = p_adm_id
      AND rainfall_date = p_rainfall_date;

    p_message := 'Rainfall value updated. Commit or rollback in the calling program.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_message := 'No observation found for that area and date.';
        RAISE_APPLICATION_ERROR(-20002, p_message);

    WHEN VALUE_ERROR THEN
        p_message := 'A supplied value has an invalid format or size.';
        RAISE_APPLICATION_ERROR(-20003, p_message);

    WHEN OTHERS THEN
        p_message := 'Rainfall update failed: ' || SQLERRM;
        RAISE;
END;
/
SHOW ERRORS PROCEDURE pr_update_rainfall
