
-- Name: Ishimwe Ntwari Dylan
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
-- Phase VI: Restricted Day Function

CREATE OR REPLACE FUNCTION fn_is_restricted_day (
    p_check_date IN DATE DEFAULT TRUNC(SYSDATE)
)
RETURN VARCHAR2
IS
    v_day VARCHAR2(3);
    v_holiday_count NUMBER;
    v_upcoming_start DATE;
    v_upcoming_end DATE;
BEGIN
    v_day := TO_CHAR(
        p_check_date,
        'DY',
        'NLS_DATE_LANGUAGE=ENGLISH'
    );

    v_upcoming_start :=
        ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1);

    v_upcoming_end :=
        ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 2);

    SELECT COUNT(*)
    INTO v_holiday_count
    FROM HOLIDAYS
    WHERE TRUNC(HOLIDAY_DATE) = TRUNC(p_check_date)
      AND (
          TRUNC(p_check_date) = TRUNC(SYSDATE)
          OR (
              p_check_date >= v_upcoming_start
              AND p_check_date < v_upcoming_end
          )
      );

    IF v_day NOT IN ('SAT', 'SUN')
       OR v_holiday_count > 0 THEN
        RETURN 'Y';
    ELSE
        RETURN 'N';
    END IF;
END;
/
