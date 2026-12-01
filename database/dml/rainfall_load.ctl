OPTIONS (SKIP=1)
LOAD DATA
INFILE 'data/staging/rainfall_raw.csv'
APPEND
INTO TABLE rainfall_staging
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
    rainfall_date DATE "YYYY-MM-DD",
    adm_level,
    adm_id,
    pcode,
    n_pixels,
    rfh,
    rfh_avg,
    r1h,
    r1h_avg,
    r3h,
    r3h_avg,
    rfq,
    r1q,
    r3q,
    version,
    esa_source,
    esa_processed DATE "YYYY-MM-DD"
)
