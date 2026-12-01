# Phase V — PL/SQL Development

**Student:** Ishimwe Ntwari Dylan  
**Student ID:** 29764  
**Group:** I  
**Project:** Rwanda Rainfall Monitoring and Flood Risk Assessment System

## Design Questions

### 1. What business problems do the procedures and functions solve, and why should the logic be in the database?

Procedures will update rainfall observations, calculate rainfall summaries for administrative areas, and process rainfall records in bulk.. Functions will calculate rainfall summaries, look up administrative-area information, validate rainfall values, and return rainfall comparisons.

Keeping these rules in the database applies the same validation and calculations whenever the database is accessed, rather than relying on each application to implement them separately.

### 2. How will the code adapt if a column's type or size changes?

Where possible, parameters and variables will use `%TYPE` and `%ROWTYPE` based on existing table columns. This reduces duplicated type definitions and helps the code adapt when a referenced column changes.

### 3. Which values may change, and how will they be kept out of hard-coded logic?

Date ranges, administrative-area IDs, rainfall thresholds, and version values may change. They will be supplied as parameters where appropriate. Reusable business values will be defined in one place rather than repeated throughout the code.

### 4. Which Oracle errors may occur, and how will they be presented?

Possible errors include `NO_DATA_FOUND`, `TOO_MANY_ROWS`, `DUP_VAL_ON_INDEX`, and `VALUE_ERROR`, as well as invalid input and foreign-key violations. Subprograms will handle expected errors and raise clear application messages using `RAISE_APPLICATION_ERROR` where appropriate.

### 5. Where should COMMIT happen, and why?

The calling program or test script should normally control `COMMIT` and `ROLLBACK`. This lets multiple procedures participate in one transaction and allows the caller to undo the complete operation if a later step fails.

### 6. What will the window-function results show, and what decisions can they support?

The analyses will rank administrative areas by rainfall, compare rainfall with the previous period, calculate running rainfall totals, and compare each area's rainfall with its overall average. These results can help identify high-rainfall areas and changing rainfall patterns.

### 7. How will successful compilation be proven?

After creating the objects, scripts will query `USER_OBJECTS` and `USER_ERRORS` to verify that each procedure, function, package, and package body is valid and has no compilation errors.

### 8. What naming convention will be used, and why?

Procedures will use `pr_`, functions `fn_`, packages `pkg_`, cursors `cur_`, exceptions `ex_`, parameters `p_`, and local variables `v_`. Consistent names make the code easier to read, test, and maintain.
