-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System
-- Student: Ishimwe Ntwari Dylan
-- Student ID: 29764
-- Group: I
-- Phase: IV - Constraints

-- Administrative area checks
ALTER TABLE administrative_area
ADD CONSTRAINT ck_adm_area_level
CHECK (adm_level IN (1, 2)) ENABLE VALIDATE;

ALTER TABLE administrative_area
ADD CONSTRAINT ck_adm_area_pixels
CHECK (n_pixels > 0) ENABLE VALIDATE;

-- Rainfall period check
ALTER TABLE rainfall_period
ADD CONSTRAINT ck_rainfall_period_version
CHECK (version IN ('final', 'prelim', 'forecast')) ENABLE VALIDATE;

-- Metadata relationship: deleting metadata sets the FK to NULL
ALTER TABLE rainfall_period
ADD CONSTRAINT fk_period_metadata
FOREIGN KEY (metadata_id)
REFERENCES dataset_metadata(metadata_id)
ON DELETE SET NULL ENABLE VALIDATE;

-- Observation relationship to administrative area
-- Default Oracle delete rule: NO ACTION
ALTER TABLE rainfall_observation
ADD CONSTRAINT fk_obs_area
FOREIGN KEY (adm_id)
REFERENCES administrative_area(adm_id) ENABLE VALIDATE;

-- Observation relationship to rainfall period
-- Deleting a period deletes its observations
ALTER TABLE rainfall_observation
ADD CONSTRAINT fk_obs_period
FOREIGN KEY (rainfall_date)
REFERENCES rainfall_period(rainfall_date)
ON DELETE CASCADE ENABLE VALIDATE;
