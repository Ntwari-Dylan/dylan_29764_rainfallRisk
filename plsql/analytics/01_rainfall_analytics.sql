-- Name: Rainfall Analytic Queries
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

-- QUERY 1:
-- Business question: Which areas had the highest average rainfall
-- during August 2020?
-- RANK assigns rank 1 to the highest average. Areas with equal
-- averages receive the same rank.

SELECT pcode,
       avg_rfh,
       RANK() OVER (ORDER BY avg_rfh DESC) AS rainfall_rank
FROM (
    SELECT a.pcode,
           AVG(o.rfh) AS avg_rfh
    FROM administrative_area a
    JOIN rainfall_observation o
      ON o.adm_id = a.adm_id
    WHERE o.rainfall_date BETWEEN DATE '2020-08-01'
                             AND DATE '2020-08-31'
    GROUP BY a.pcode
)
ORDER BY rainfall_rank;


-- QUERY 2:
-- Business question: For area 1011452, what was the rainfall
-- on each date, and what was its average over the latest
-- 7 observations up to that date?
-- The first rows have fewer than 7 observations to average.

SELECT rainfall_date,
       rfh,
       ROUND(
           AVG(rfh) OVER (
               ORDER BY rainfall_date
               ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
           ),
           6
       ) AS moving_avg_7
FROM rainfall_observation
WHERE adm_id = 1011452
  AND rainfall_date BETWEEN DATE '2020-08-01'
                       AND DATE '2020-08-31'
ORDER BY rainfall_date;


-- QUERY 3:
-- Business question: Within each area, which dates had the
-- highest rainfall during August 2020?
-- DENSE_RANK ranks each area's observations separately.
-- Equal rainfall values receive the same rank.

SELECT a.pcode,
       o.rainfall_date,
       o.rfh,
       DENSE_RANK() OVER (
           PARTITION BY o.adm_id
           ORDER BY o.rfh DESC
       ) AS rainfall_day_rank
FROM administrative_area a
JOIN rainfall_observation o
  ON o.adm_id = a.adm_id
WHERE o.rainfall_date BETWEEN DATE '2020-08-01'
                         AND DATE '2020-08-31'
ORDER BY a.pcode, rainfall_day_rank;
