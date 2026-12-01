-- Name: pkg_rainfall_tools
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

CREATE OR REPLACE PACKAGE pkg_rainfall_tools AS
    FUNCTION observation_count (
        p_adm_id     IN rainfall_observation.adm_id%TYPE,
        p_start_date IN rainfall_observation.rainfall_date%TYPE,
        p_end_date   IN rainfall_observation.rainfall_date%TYPE
    ) RETURN NUMBER;
END pkg_rainfall_tools;
/

CREATE OR REPLACE PACKAGE BODY pkg_rainfall_tools AS

    -- Private helper: not available outside this package.
    FUNCTION valid_date_range (
        p_start_date IN DATE,
        p_end_date   IN DATE
    ) RETURN BOOLEAN
    IS
    BEGIN
        RETURN p_start_date IS NOT NULL
           AND p_end_date IS NOT NULL
           AND p_start_date <= p_end_date;
    END valid_date_range;

    FUNCTION observation_count (
        p_adm_id     IN rainfall_observation.adm_id%TYPE,
        p_start_date IN rainfall_observation.rainfall_date%TYPE,
        p_end_date   IN rainfall_observation.rainfall_date%TYPE
    ) RETURN NUMBER
    IS
        v_count NUMBER;
    BEGIN
        IF NOT valid_date_range(p_start_date, p_end_date) THEN
            RAISE_APPLICATION_ERROR(-20051, 'Invalid date range.');
        END IF;

        SELECT COUNT(*)
        INTO v_count
        FROM rainfall_observation
        WHERE adm_id = p_adm_id
          AND rainfall_date BETWEEN p_start_date AND p_end_date;

        RETURN v_count;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END observation_count;

END pkg_rainfall_tools;
/

SHOW ERRORS;
