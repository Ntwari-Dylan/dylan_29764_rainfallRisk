-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
-- Student: Ishimwe Ntwari Dylan
-- Student ID: 29764
-- Group: I
-- Phase: IV - Views

-- View 1: Detailed rainfall reporting
CREATE OR REPLACE VIEW vw_rainfall_reporting AS
SELECT
    o.adm_id,
    a.adm_level,
    a.pcode,
    o.rainfall_date,
    p.version,
    o.rfh,
    o.rfh_avg,
    o.r1h,
    o.r1h_avg,
    o.r3h,
    o.r3h_avg,
    o.rfq,
    o.r1q,
    o.r3q,
    m.esa_source
FROM rainfall_observation o
JOIN administrative_area a
    ON o.adm_id = a.adm_id
JOIN rainfall_period p
    ON o.rainfall_date = p.rainfall_date
LEFT JOIN dataset_metadata m
    ON p.metadata_id = m.metadata_id;

-- View 2: Rainfall summary
CREATE OR REPLACE VIEW vw_rainfall_summary AS
SELECT
    rainfall_date,
    COUNT(*) AS observation_count,
    AVG(rfh) AS average_rainfall,
    MAX(rfh) AS maximum_rainfall
FROM rainfall_observation
GROUP BY rainfall_date;

-- View 3: Protected reporting view
CREATE OR REPLACE VIEW vw_rainfall_protected AS
SELECT
    adm_id,
    pcode,
    rainfall_date,
    version,
    rfh,
    rfh_avg
FROM vw_rainfall_reporting
WITH READ ONLY;
