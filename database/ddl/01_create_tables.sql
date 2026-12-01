
/*
    Script: 01_create_tables.sql
    Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
    Student: Ishimwe Ntwari Dylan
    Student ID: 29764
    Group: I

    Purpose: Create the four main database tables.
*/

-- 1. Dataset Metadata
CREATE TABLE dataset_metadata (
    metadata_id NUMBER(10,0),
    esa_source VARCHAR2(100) NOT NULL,
    esa_processed DATE NOT NULL,

    CONSTRAINT pk_dataset_metadata
        PRIMARY KEY (metadata_id)
        USING INDEX TABLESPACE RAINRISK_IDX
)
TABLESPACE RAINRISK_DATA;


-- 2. Administrative Area
CREATE TABLE administrative_area (
    adm_id NUMBER(10,0),
    adm_level NUMBER(1,0) NOT NULL,
    pcode VARCHAR2(20) NOT NULL,
    n_pixels NUMBER(3,0) NOT NULL,

    CONSTRAINT pk_administrative_area
        PRIMARY KEY (adm_id)
        USING INDEX TABLESPACE RAINRISK_IDX
)
TABLESPACE RAINRISK_DATA;


-- 3. Rainfall Period
CREATE TABLE rainfall_period (
    rainfall_date DATE,
    version VARCHAR2(20) NOT NULL,
    metadata_id NUMBER(10,0),

    CONSTRAINT pk_rainfall_period
        PRIMARY KEY (rainfall_date)
        USING INDEX TABLESPACE RAINRISK_IDX
)
TABLESPACE RAINRISK_DATA;


-- 4. Rainfall Observation
CREATE TABLE rainfall_observation (
    adm_id NUMBER(10,0),
    rainfall_date DATE,
    rfh NUMBER(12,6),
    rfh_avg NUMBER(12,6),
    r1h NUMBER(12,6),
    r1h_avg NUMBER(12,6),
    r3h NUMBER(12,6),
    r3h_avg NUMBER(12,6),
    rfq NUMBER(12,6),
    r1q NUMBER(12,6),
    r3q NUMBER(12,6),

    CONSTRAINT pk_rainfall_observation
        PRIMARY KEY (adm_id, rainfall_date)
        USING INDEX TABLESPACE RAINRISK_IDX
)
TABLESPACE RAINRISK_DATA;
