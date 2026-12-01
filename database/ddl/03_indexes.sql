-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
-- Student: Ishimwe Ntwari Dylan
-- Student ID: 29764
-- Group: I
-- Phase: IV - Indexes

-- Index for metadata foreign key
CREATE INDEX idx_period_metadata
ON rainfall_period(metadata_id)
TABLESPACE RAINRISK_IDX;

-- Index for observation date foreign key
CREATE INDEX idx_obs_period
ON rainfall_observation(rainfall_date)
TABLESPACE RAINRISK_IDX;

-- Composite index for date and administrative area searches
CREATE INDEX idx_obs_date_area
ON rainfall_observation(rainfall_date, adm_id)
TABLESPACE RAINRISK_IDX;

-- Unique function-based index for normalized source and processing date
CREATE UNIQUE INDEX idx_uq_metadata_source
ON dataset_metadata(UPPER(esa_source), esa_processed)
TABLESPACE RAINRISK_IDX;
