-- Name: pr_area_rainfall_summary
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

CREATE OR REPLACE PROCEDURE pr_area_rainfall_summary (
    p_adm_id       IN  rainfall_observation.adm_id%TYPE,
    p_start_date   IN  rainfall_observation.rainfall_date%TYPE,
    p_end_date     IN  rainfall_observation.rainfall_date%TYPE,
    p_avg_rfh      OUT NUMBER,
    p_observation_count OUT NUMBER,
    p_message      OUT VARCHAR2
)
IS
BEGIN
    IF p_start_date IS NULL
       OR p_end_date IS NULL
       OR p_start_date > p_end_date THEN
        RAISE_APPLICATION_ERROR(-20011, 'Invalid date range.');
    END IF;

    SELECT AVG(rfh), COUNT(*)
    INTO p_avg_rfh, p_observation_count
    FROM rainfall_observation
    WHERE adm_id = p_adm_id
      AND rainfall_date BETWEEN p_start_date AND p_end_date;

    IF p_observation_count = 0 THEN
        p_avg_rfh := NULL;
        p_message := 'No observations found for this area and date range.';
    ELSE
        p_message := 'Rainfall summary retrieved successfully.';
    END IF;

EXCEPTION
    WHEN VALUE_ERROR THEN
        p_message := 'Invalid value supplied.';
        RAISE;
    WHEN OTHERS THEN
        p_message := 'Summary failed: ' || SQLERRM;
        RAISE;
END;
/

SHOW ERRORS;
