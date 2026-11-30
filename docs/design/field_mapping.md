# Raw Dataset Field Mapping

This document shows how the 17 columns from the original rainfall dataset are mapped to the proposed normalized database tables.

| No. | Original Field | Target Table | Target Column | Explanation |
|---:|---|---|---|---|
| 1 | date | RainfallPeriod | date | Identifies the dekadal rainfall period. |
| 2 | adm_level | AdministrativeArea | adm_level | Stores the administrative level. |
| 3 | adm_id | AdministrativeArea | adm_id | Identifies each administrative area. |
| 4 | pcode | AdministrativeArea | pcode | Stores the area code. |
| 5 | n_pixels | AdministrativeArea | n_pixels | Stores the number of pixels associated with the area. |
| 6 | rfh | RainfallObservation | rfh | Stores the rainfall indicator value. |
| 7 | rfh_avg | RainfallObservation | rfh_avg | Stores the average rainfall indicator value. |
| 8 | r1h | RainfallObservation | r1h | Stores the rainfall indicator value. |
| 9 | r1h_avg | RainfallObservation | r1h_avg | Stores the average rainfall indicator value. |
| 10 | r3h | RainfallObservation | r3h | Stores the rainfall indicator value. |
| 11 | r3h_avg | RainfallObservation | r3h_avg | Stores the average rainfall indicator value. |
| 12 | rfq | RainfallObservation | rfq | Stores the rainfall indicator value. |
| 13 | r1q | RainfallObservation | r1q | Stores the rainfall indicator value. |
| 14 | r3q | RainfallObservation | r3q | Stores the rainfall indicator value. |
| 15 | version | RainfallPeriod | version | Identifies the data version for the rainfall period. |
| 16 | esa_source | DatasetMetadata | esa_source | Stores the dataset source. |
| 17 | esa_processed | DatasetMetadata | esa_processed | Stores the dataset processing date. |

## Fields Requiring Special Attention

- `adm_id` is used as the primary key of AdministrativeArea.
- `pcode` is not used as a primary key because RW36 appears with two different administrative IDs.
- `date` is the primary key of RainfallPeriod.
- The combination of `adm_id` and `date` forms the composite primary key of RainfallObservation.
- `esa_source` and `esa_processed` are constant in the current dataset and are treated as dataset-level metadata.

## Data Type Conversion Checklist

The following conversions will be considered during database implementation:

- `date`: convert to an appropriate date format.
- `adm_level`: integer.
- `adm_id`: integer.
- `pcode`: text.
- `n_pixels`: integer, after confirming its values are whole numbers.
- Rainfall indicator fields: numeric.
- `version`: text.
- `esa_source`: text.
- `esa_processed`: date.

The original Parquet files will remain unchanged. Data cleaning and conversion will be performed on working copies during implementation.
## Additional Database Field

The following field will be introduced during database design. It does not exist in the original raw dataset.

| Field | Target Table | Key | Explanation |
|---|---|---|---|
| metadata_id | DatasetMetadata | Primary Key (PK) | Uniquely identifies the dataset metadata record. |

The `metadata_id` field will also be included in the RainfallPeriod table as a Foreign Key (FK). It connects each rainfall period to its dataset metadata.

This field will be generated during database implementation.
