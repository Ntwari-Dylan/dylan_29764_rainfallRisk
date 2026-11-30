# Normalization of the Rainfall Dataset

## 1. Unnormalized Form (UNF)

The original dataset contains 17 columns. Each row represents rainfall measurements for one administrative area on one dekadal date.

The raw data has no visible repeating groups, but it has not yet been separated into related tables. The following are three actual records from the raw dataset.

| date | adm_level | adm_id | pcode | n_pixels | rfh | rfh_avg | r1h | r1h_avg | r3h | r3h_avg | rfq | r1q | r3q | version | esa_source | esa_processed |
|---|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|---|
| 1990-09-01 | 2 | 1011469 | RW26 | 22.0 | 16.454546 | 23.366667 | 35.181816 | 45.79091 | 47.545456 | 68.46667 | 75.63295 | 79.112220 | 71.52285 | final | HDX | 2026-04-08 |
| 1993-02-11 | 2 | 1011455 | RW13 | 7.0 | 26.571428 | 30.823810 | 94.571430 | 82.09524 | 296.714300 | 257.56668 | 88.12974 | 114.324760 | 114.90959 | final | HDX | 2026-04-08 |
| 2024-04-21 | 2 | 1011449 | RW45 | 27.0 | 91.259260 | 49.492590 | 195.444440 | 169.61604 | 329.629640 | 404.88025 | 176.64650 | 114.791534 | 81.64083 | final | HDX | 2026-04-08 |

## 2. First Normal Form (1NF)

A table is in 1NF when each field contains one value and there are no repeating groups.

The raw dataset satisfies 1NF because each column contains a single value for each record. For example, each record has one date, one administrative area ID, one version, and one value for each rainfall indicator. There are no lists or multiple values stored in a single field.

Therefore, the table structure remains the same in 1NF. No columns are split at this stage.
