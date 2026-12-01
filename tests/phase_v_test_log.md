# Phase V Test Log

**Student:** Ishimwe Ntwari Dylan  
**Student ID:** 29764  
**Group:** I  
**Project:** Rwanda Rainfall Monitoring and Flood Risk Assessment System  
**Database:** GROUPI_29764_DYLAN_RAINRISK_DB

## Test results

| Test | Expected result | Actual result | Status |
|---|---|---|---|
| Update rainfall procedure | Return old value and message | Old value: 2.045455; update message returned; transaction rolled back | PASS |
| Area summary procedure | Count and average for area 1011452 in August 2020 | Count: 3; average: 2.727273 | PASS |
| Total rainfall function | Sum for area 1011452 in August 2020 | 8.181819 | PASS |
| Rainfall validation function | Positive and zero return 1; negative and NULL return 0 | 1, 1, 0, 0 | PASS |
| Area code lookup function | Return code for area 1011452 | RW28 | PASS |
| Bulk rainfall procedure | Print areas in descending average rainfall order | Completed; areas printed in descending order | PASS |
| Package observation count | Return count for area 1011452 in August 2020 | 3 | PASS |
| Analytic query 1 | Rank areas by average rainfall | 35 rows returned | PASS |
| Analytic query 2 | Show rainfall and moving average for area 1011452 | 3 rows returned | PASS |
| Analytic query 3 | Rank rainfall observations within each area | 108 rows returned | PASS |
| Invalid rainfall input | Reject negative rainfall | ORA-20001 returned | PASS |
| Invalid date range | Reject start date after end date | ORA-20051 returned | PASS |
| Rollback after partial update | Restore original value after test failure | Original and restored values both 2.045455 | PASS |
| Object compilation check | All Phase V objects VALID | 8 objects VALID | PASS |

## Notes

- The update procedure test was rolled back; the original data was preserved.
- The rollback demonstration deliberately raised an error after an update, then rolled back to a savepoint. The original value was restored.
- Analytic queries ran successfully against the Phase IV data.

### Additional edge-case tests

- Area summary with an area ID that has no observations: count `0`, average `NULL`, and the expected no-observations message.
- Package observation count for the same area and date range: `0`.
- Update using a nonexistent observation: correctly raised `ORA-20002`.
- Summary with a reversed date range: correctly raised `ORA-20011`.
- Total rainfall with a reversed date range: correctly raised `ORA-20021`.
- Area lookup using a missing ID: correctly raised `ORA-20031`.
- Top rainfall areas with a reversed date range: correctly raised `ORA-20041`.
- Invalid negative rainfall: correctly raised `ORA-20001`.
- Package date-range validation: correctly raised `ORA-20051`.
- Rollback test: the temporary update was rolled back and the original rainfall value was restored.
