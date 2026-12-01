-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
-- Student: Ishimwe Ntwari Dylan
-- Student ID: 29764
-- Group: I
-- Phase: IV - Staging Table

CREATE TABLE rainfall_staging (
    rainfall_date VARCHAR2(30),
    adm_level VARCHAR2(30),
    adm_id VARCHAR2(30),
    pcode VARCHAR2(30),
    n_pixels VARCHAR2(30),
    rfh VARCHAR2(50),
    rfh_avg VARCHAR2(50),
    r1h VARCHAR2(50),
    r1h_avg VARCHAR2(50),
    r3h VARCHAR2(50),
    r3h_avg VARCHAR2(50),
    rfq VARCHAR2(50),
    r1q VARCHAR2(50),
    r3q VARCHAR2(50),
    version VARCHAR2(30),
    esa_source VARCHAR2(100),
    esa_processed VARCHAR2(30)
)
TABLESPACE RAINRISK_DATA;
