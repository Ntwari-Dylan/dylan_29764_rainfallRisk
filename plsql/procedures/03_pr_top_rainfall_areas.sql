-- Name: pr_top_rainfall_areas
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

CREATE OR REPLACE PROCEDURE pr_top_rainfall_areas (
    p_start_date IN rainfall_observation.rainfall_date%TYPE,
    p_end_date   IN rainfall_observation.rainfall_date%TYPE
)
IS
    CURSOR c_ranked_areas IS
        SELECT a.adm_id,
               a.pcode,
               AVG(o.rfh) AS avg_rfh
        FROM administrative_area a
        JOIN rainfall_observation o
          ON o.adm_id = a.adm_id
        WHERE o.rainfall_date BETWEEN p_start_date AND p_end_date
        GROUP BY a.adm_id, a.pcode
        ORDER BY AVG(o.rfh) DESC;

    TYPE t_area_rows IS TABLE OF c_ranked_areas%ROWTYPE;
    v_area_rows t_area_rows;
BEGIN
    IF p_start_date IS NULL
       OR p_end_date IS NULL
       OR p_start_date > p_end_date THEN
        RAISE_APPLICATION_ERROR(-20041, 'Invalid date range.');
    END IF;

    OPEN c_ranked_areas;

    LOOP
        FETCH c_ranked_areas
        BULK COLLECT INTO v_area_rows
        LIMIT 10;

        EXIT WHEN v_area_rows.COUNT = 0;

        FOR i IN 1 .. v_area_rows.COUNT LOOP
            DBMS_OUTPUT.PUT_LINE(
                'Area: ' || v_area_rows(i).pcode ||
                ', Average rainfall: ' || ROUND(v_area_rows(i).avg_rfh, 6)
            );
        END LOOP;
    END LOOP;

    CLOSE c_ranked_areas;

EXCEPTION
    WHEN OTHERS THEN
        IF c_ranked_areas%ISOPEN THEN
            CLOSE c_ranked_areas;
        END IF;
        RAISE;
END;
/

SHOW ERRORS;
