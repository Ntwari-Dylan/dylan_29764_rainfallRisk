# Data Dictionary

## 1. Introduction

This data dictionary describes the four tables proposed for the Rwanda Rainfall Monitoring and Flood Risk Assessment System. It explains the purpose of each column, its key status, meaning, and whether a value is required or must be unique.

## 2. AdministrativeArea Table

This table stores information about administrative areas in Rwanda.

| Column | Key | Description | Required | Unique |
|---|---|---|---|---|
| adm_id | PK | Unique identifier for an administrative area. | Yes | Yes |
| adm_level | | Administrative level of the area. | Yes | No |
| pcode | | Area code provided by the dataset. | Yes | No |
| n_pixels | | Number of pixels associated with the administrative area. | Yes | No |

## 3. RainfallPeriod Table

This table stores the dekadal rainfall dates and their data versions.

| Column | Key | Description | Required | Unique |
|---|---|---|---|---|
| date | PK | Date representing the beginning of a dekadal rainfall period. | Yes | Yes |
| version | | Version of the rainfall data: final, prelim, or forecast. | Yes | No |
| metadata_id | FK | Identifies the dataset metadata associated with the rainfall period. | Yes | No |

## 4. RainfallObservation Table

This table stores rainfall measurements for each administrative area and rainfall period.

| Column | Key | Description | Required | Unique |
|---|---|---|---|---|
| adm_id | PK, FK | Identifies the administrative area. | Yes | No |
| date | PK, FK | Identifies the rainfall period. | Yes | No |
| rfh | | Rainfall indicator value. | No | No |
| rfh_avg | | Average rainfall indicator value. | No | No |
| r1h | | Rainfall indicator value. | No | No |
| r1h_avg | | Average rainfall indicator value. | No | No |
| r3h | | Rainfall indicator value. | No | No |
| r3h_avg | | Average rainfall indicator value. | No | No |
| rfq | | Rainfall indicator value. | No | No |
| r1q | | Rainfall indicator value. | No | No |
| r3q | | Rainfall indicator value. | No | No |

The combination of adm_id and date forms the composite primary key. Rainfall indicator fields are optional because the raw dataset contains missing values in some of these columns.

## 5. DatasetMetadata Table

This table stores information about the source and processing date of the dataset.

| Column | Key | Description | Required | Unique |
|---|---|---|---|---|
| metadata_id | PK | Unique identifier for the dataset metadata record. | Yes | Yes |
| esa_source | | Source of the rainfall dataset. | Yes | No |
| esa_processed | | Date when the dataset was processed. | Yes | No |

## 6. Relationships Between Tables

The proposed database contains the following relationships:

1. AdministrativeArea to RainfallObservation: One-to-Many.
2. RainfallPeriod to RainfallObservation: One-to-Many.
3. DatasetMetadata to RainfallPeriod: One-to-Many.

Each rainfall observation belongs to one administrative area and one rainfall period. Each rainfall period is associated with one dataset metadata record.

## 7. Notes

- PK means Primary Key.
- FK means Foreign Key.
- The combination of adm_id and date uniquely identifies a rainfall observation.
- The pcode field is not unique because RW36 appears with two different administrative IDs in the raw dataset.
- Rainfall indicator fields can contain missing values.
- Oracle data types and column sizes will be defined during Phase IV implementation.
