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

- Missing values: `r1h`, `r1h_avg`, and `r1q` each contain 72 missing values. `r3h`, `r3h_avg`, and `r3q` each contain 288 missing values. The total is 1,080 missing cells.
- Exact duplicate rows: 0.
- Repeated records with the same date, administrative level, and area ID: 0.
- Negative values in the nine rainfall-related columns checked: 0.
- Administrative levels: 8,150 records at level 1 and 50,530 at level 2.
- Unique area codes (`pcode`): 35.

No data has been cleaned or modified. The missing values will be handled during the cleaning stage in Phase IV.
