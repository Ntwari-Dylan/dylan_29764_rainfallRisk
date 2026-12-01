-- Name: fn_area_pcode
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

CREATE OR REPLACE FUNCTION fn_area_pcode (
    p_adm_id IN administrative_area.adm_id%TYPE
) RETURN VARCHAR2
IS
    v_pcode administrative_area.pcode%TYPE;
BEGIN
    SELECT pcode
    INTO v_pcode
    FROM administrative_area
    WHERE adm_id = p_adm_id;

    RETURN v_pcode;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20031, 'Area ID was not found.');
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20032, 'Invalid area ID value.');
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS;
