# Dataset Card

## Dataset name
Rwanda: Rainfall Indicators at Subnational Level

## Source
Original source: World Food Programme (WFP), via HDX  
Dataset copy: Electric Sheep Africa on Hugging Face  
https://huggingface.co/datasets/electricsheepafrica/africa-rwa-rainfall-subnational

## Licence
CC BY 4.0

## Format and size
Format: Parquet  
Files:
- `train-00000-of-00001.parquet` — 3.77 MB
- `test-00000-of-00001.parquet` — 972 KB
- Total: approximately 4.74 MB

## Date collected
30 November 2026

## What one record represents
One record represents rainfall information for an administrative area of Rwanda during a 10-day (dekadal) period. The dataset includes rainfall measurements and related indicators.

## Intended use
The dataset will be used for an academic rainfall monitoring and flood risk assessment project. Rainfall threshold alerts indicate that a configured monitoring threshold was crossed; they are not official flood warnings or validated flood predictions.

## Limitations
The rainfall data includes satellite-based estimates. Rainfall measurements alone do not confirm that a flood occurred.
## Data Quality Check

The combined dataset contains 58,680 records and 17 columns.

- **Date range:** 1981-01-01 to 2026-04-01
- **Administrative levels:** Level 1 — 8,150 records; Level 2 — 50,530 records
- **Unique area codes (`pcode`):** 35
- **Exact duplicate rows:** 0
- **Repeated area-date records:** 0
- **Negative values in rainfall fields:** 0

### Missing Values

There are 1,080 missing cells in the rainfall-related columns:

- `r1h`: 72
- `r1h_avg`: 72
- `r1q`: 72
- `r3h`: 288
- `r3h_avg`: 288
- `r3q`: 288

All other columns have 0 missing values.
- **Area-code inconsistency:** `RW36` is associated with two Level 2 area IDs (`1011443` and `1011471`); the dataset has 36 distinct `adm_id` values but 35 distinct `pcode` values.
- **Version values:** `final` — 58,536 records; `prelim` — 108; `forecast` — 36.
