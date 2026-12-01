-- Name: fn_valid_rainfall
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

CREATE OR REPLACE FUNCTION fn_valid_rainfall (
    p_rfh IN NUMBER
) RETURN NUMBER
IS
BEGIN
    IF p_rfh IS NULL OR p_rfh < 0 THEN
        RETURN 0;
    END IF;

    RETURN 1;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RETURN 0;
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS;
