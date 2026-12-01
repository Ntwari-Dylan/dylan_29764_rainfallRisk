-- Name: fn_total_rainfall
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

CREATE OR REPLACE FUNCTION fn_total_rainfall (
    p_adm_id     IN rainfall_observation.adm_id%TYPE,
    p_start_date IN rainfall_observation.rainfall_date%TYPE,
    p_end_date   IN rainfall_observation.rainfall_date%TYPE
) RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    IF p_start_date IS NULL
       OR p_end_date IS NULL
       OR p_start_date > p_end_date THEN
        RAISE_APPLICATION_ERROR(-20021, 'Invalid date range.');
    END IF;

    SELECT SUM(rfh)
    INTO v_total
    FROM rainfall_observation
    WHERE adm_id = p_adm_id
      AND rainfall_date BETWEEN p_start_date AND p_end_date;

    RETURN NVL(v_total, 0);

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20022, 'Invalid input value.');
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS;
