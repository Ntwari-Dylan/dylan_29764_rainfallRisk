
# Data Dictionary
## Rwanda Rainfall Monitoring and Flood Risk Assessment System

**Student:** Ishimwe Ntwari Dylan  
**Student ID:** 29764  
**Group:** I  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Database:** Oracle 21c  
**PDB:** GROUPI_29764_DYLAN_RAINRISK_DB

---

## 1. Dataset Metadata

Stores information about the source and processing date of the rainfall dataset.

| Column | Data Type | Null? | Key / Constraint | Description |
|---|---|---|---|---|
| metadata_id | NUMBER(10,0) | No | PK | Unique metadata identifier |
| esa_source | VARCHAR2(100) | No | NOT NULL | Dataset source |
| esa_processed | DATE | No | NOT NULL | Dataset processing date |

**Expected records:** 1

## 2. Administrative Area

Stores information about the geographical administrative areas.

| Column | Data Type | Null? | Key / Constraint | Description |
|---|---|---|---|---|
| adm_id | NUMBER(10,0) | No | PK | Unique administrative area identifier |
| adm_level | NUMBER(1,0) | No | NOT NULL, CHECK | Administrative level (1 or 2) |
| pcode | VARCHAR2(20) | No | NOT NULL | Administrative area code |
| n_pixels | NUMBER(3,0) | No | NOT NULL, CHECK | Number of pixels representing the area |

**Expected records:** 36

## 3. Rainfall Period

Stores rainfall reporting dates, dataset versions and metadata references.

| Column | Data Type | Null? | Key / Constraint | Description |
|---|---|---|---|---|
| rainfall_date | DATE | No | PK | Unique rainfall reporting date |
| version | VARCHAR2(20) | No | NOT NULL, CHECK | Dataset version: final, prelim or forecast |
| metadata_id | NUMBER(10,0) | Yes | FK | Reference to dataset metadata |

**Expected records:** 1,630

## 4. Rainfall Observation

Stores rainfall measurements for each administrative area and reporting date.

| Column | Data Type | Null? | Key / Constraint | Description |
|---|---|---|---|---|
| adm_id | NUMBER(10,0) | No | PK, FK | Administrative area identifier |
| rainfall_date | DATE | No | PK, FK | Rainfall reporting date |
| rfh | NUMBER(12,6) | Yes | — | Rainfall indicator |
| rfh_avg | NUMBER(12,6) | Yes | — | Average rainfall indicator |
| r1h | NUMBER(12,6) | Yes | — | One-hour rainfall indicator |
| r1h_avg | NUMBER(12,6) | Yes | — | Average one-hour rainfall |
| r3h | NUMBER(12,6) | Yes | — | Three-hour rainfall indicator |
| r3h_avg | NUMBER(12,6) | Yes | — | Average three-hour rainfall |
| rfq | NUMBER(12,6) | Yes | — | Rainfall quality indicator |
| r1q | NUMBER(12,6) | Yes | — | One-hour quality indicator |
| r3q | NUMBER(12,6) | Yes | — | Three-hour quality indicator |

**Expected records:** 58,680

---

## 5. Primary Keys

| Table | Primary Key |
|---|---|
| dataset_metadata | metadata_id |
| administrative_area | adm_id |
| rainfall_period | rainfall_date |
| rainfall_observation | adm_id, rainfall_date |

The composite primary key in rainfall_observation prevents duplicate observations for the same administrative area and rainfall date.

## 6. Foreign Keys and Delete Rules

| Constraint | Child Table | Parent Table | Delete Rule |
|---|---|---|---|
| fk_period_metadata | rainfall_period | dataset_metadata | ON DELETE SET NULL |
| fk_obs_area | rainfall_observation | administrative_area | NO ACTION |
| fk_obs_period | rainfall_observation | rainfall_period | ON DELETE CASCADE |

The metadata reference is optional because a rainfall period may exist without a metadata record.

Deleting a rainfall period removes its associated observations. Deleting an administrative area is prevented while observations reference it.

## 7. Check Constraints

| Constraint | Table | Rule |
|---|---|---|
| ck_adm_area_level | administrative_area | adm_level IN (1,2) |
| ck_adm_area_pixels | administrative_area | n_pixels > 0 |
| ck_rainfall_period_version | rainfall_period | version IN ('final','prelim','forecast') |

## 8. Indexes

All indexes are stored in the RAINRISK_IDX tablespace.

| Index | Table | Purpose |
|---|---|---|
| PK_DATASET_METADATA | dataset_metadata | Primary key lookup |
| PK_ADMINISTRATIVE_AREA | administrative_area | Primary key lookup and area foreign key support |
| PK_RAINFALL_PERIOD | rainfall_period | Primary key lookup |
| PK_RAINFALL_OBSERVATION | rainfall_observation | Composite primary key lookup and area foreign key support |
| IDX_PERIOD_METADATA | rainfall_period | Metadata foreign key lookup |
| IDX_OBS_PERIOD | rainfall_observation | Reporting date foreign key lookup |
| IDX_OBS_DATE_AREA | rainfall_observation | Composite date and area searches |
| IDX_UQ_METADATA_SOURCE | dataset_metadata | Unique function-based index on UPPER(esa_source) and esa_processed |

## 9. Database Views

| View | Purpose |
|---|---|
| vw_rainfall_reporting | Joins rainfall observations with administrative areas, periods and metadata |
| vw_rainfall_summary | Summarizes rainfall observations by reporting date |
| vw_rainfall_protected | Provides read-only access to selected reporting information |

## 10. Normalization

The database design follows Third Normal Form (3NF).

- Dataset metadata is separated from rainfall periods.
- Administrative area details are stored independently.
- Rainfall periods are stored independently from measurements.
- Rainfall observations reference both administrative areas and rainfall periods.
- Repeated administrative and metadata information is not unnecessarily duplicated.

## 11. Final Data Counts

| Table | Loaded Records |
|---|---:|
| dataset_metadata | 1 |
| administrative_area | 36 |
| rainfall_period | 1,630 |
| rainfall_observation | 58,680 |
| **Total** | **60,347** |

All four tables were loaded successfully and validated. No orphan observations were found.
