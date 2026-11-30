# Normalization of the Rainfall Dataset

## 1. Unnormalized Form (UNF)

The original dataset contains 17 columns. Each row represents rainfall measurements for one administrative area on one dekadal date.

The raw data has no visible repeating groups, but it has not yet been separated into related tables. The following are three actual records from the raw dataset.

| date | adm_level | adm_id | pcode | n_pixels | rfh | rfh_avg | r1h | r1h_avg | r3h | r3h_avg | rfq | r1q | r3q | version | esa_source | esa_processed |
|---|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|---|
| 1990-09-01 | 2 | 1011469 | RW26 | 22.0 | 16.454546 | 23.366667 | 35.181816 | 45.79091 | 47.545456 | 68.46667 | 75.63295 | 79.112220 | 71.52285 | final | HDX | 2026-04-08 |
| 1993-02-11 | 2 | 1011455 | RW13 | 7.0 | 26.571428 | 30.823810 | 94.571430 | 82.09524 | 296.714300 | 257.56668 | 88.12974 | 114.324760 | 114.90959 | final | HDX | 2026-04-08 |
| 2024-04-21 | 2 | 1011449 | RW45 | 27.0 | 91.259260 | 49.492590 | 195.444440 | 169.61604 | 329.629640 | 404.88025 | 176.64650 | 114.791534 | 81.64083 | final | HDX | 2026-04-08 |

## 3. Second Normal Form (2NF)

To achieve 2NF, the table must first be in 1NF, and every non-key attribute must depend on the whole primary key, not just part of it.

In the original dataset, the composite primary key is:

**(adm_id, date)**

This is because each rainfall record belongs to one administrative area and one dekadal date.

During the data analysis, the following partial dependencies were identified:

1. `adm_id → adm_level, pcode, n_pixels`
2. `date → version`

These attributes depend on only part of the composite key. To remove these partial dependencies, the original table is divided into three related tables.

### Tables after 2NF

**1. AdministrativeArea**

| Column | Key |
|---|---|
| adm_id | Primary Key (PK) |
| adm_level | |
| pcode | |
| n_pixels | |

**2. RainfallPeriod**

| Column | Key |
|---|---|
| date | Primary Key (PK) |
| version | |

**3. RainfallObservation**

| Column | Key |
|---|---|
| adm_id | Primary Key (PK), Foreign Key (FK) |
| date | Primary Key (PK), Foreign Key (FK) |
| rfh | |
| rfh_avg | |
| r1h | |
| r1h_avg | |
| r3h | |
| r3h_avg | |
| rfq | |
| r1q | |
| r3q | |

The primary key of RainfallObservation is the combination of `adm_id` and `date`.

### Explanation

The AdministrativeArea table stores administrative information once for each area. The RainfallPeriod table stores the date and its version once. The RainfallObservation table stores rainfall measurements and links each observation to its area and period.

This separation removes the partial dependencies and organizes the data into Second Normal Form (2NF).
## 4. Third Normal Form (3NF)

A table is in Third Normal Form (3NF) when it is already in Second Normal Form (2NF) and has no transitive dependencies. This means that non-key attributes must depend directly on the primary key.

After examining the dataset, the following dependencies were identified:

1. `adm_id → adm_level, pcode, n_pixels`
2. `date → version`
3. `(adm_id, date) → rainfall measurements`

The fields `esa_source` and `esa_processed` contain constant values throughout the dataset. Therefore, they are separated into a DatasetMetadata table to avoid repeating dataset-level information.

### Final Tables After 3NF

**1. AdministrativeArea**

| Column | Key |
|---|---|
| `adm_id` | Primary Key (PK) |
| `adm_level` | |
| `pcode` | |
| `n_pixels` | |

**2. RainfallPeriod**

| Column | Key |
|---|---|
| `date` | Primary Key (PK) |
| `version` | |
| `metadata_id` | Foreign Key (FK) |

**3. RainfallObservation**

| Column | Key |
|---|---|
| `adm_id` | Primary Key (PK), Foreign Key (FK) |
| `date` | Primary Key (PK), Foreign Key (FK) |
| `rfh` | |
| `rfh_avg` | |
| `r1h` | |
| `r1h_avg` | |
| `r3h` | |
| `r3h_avg` | |
| `rfq` | |
| `r1q` | |
| `r3q` | |

**4. DatasetMetadata**

| Column | Key |
|---|---|
| `metadata_id` | Primary Key (PK) |
| `esa_source` | |
| `esa_processed` | |

### Explanation

The AdministrativeArea table stores information about each administrative area. The RainfallPeriod table stores rainfall dates and their versions. The RainfallObservation table stores rainfall measurements and connects each area to its corresponding rainfall period.

The DatasetMetadata table stores the source and processing date of the dataset. The `metadata_id` field connects DatasetMetadata to RainfallPeriod through a foreign key.

This design reduces unnecessary repetition and separates the information into four related tables.

### Conclusion

The normalization process transforms the original dataset into four related tables. The proposed structure separates administrative areas, rainfall periods, rainfall observations, and dataset metadata. It provides a foundation for the logical database design and later implementation in Oracle Database.
