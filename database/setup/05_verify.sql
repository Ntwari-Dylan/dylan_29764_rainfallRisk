-- Name: Dylan
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

-- 1. Confirm the current PDB
SHOW CON_NAME;

-- 2. Check the admin user's default and temporary tablespaces
SELECT username, default_tablespace, temporary_tablespace
FROM user_users;

-- 3. Check the admin user's tablespace quotas (-1 means unlimited)
SELECT tablespace_name, max_bytes
FROM user_ts_quotas
WHERE tablespace_name IN ('RAINRISK_DATA', 'RAINRISK_IDX');

-- 4. Check data and index tablespace size, autoextend, and maximum size
SELECT tablespace_name,
       ROUND(bytes/1024/1024) AS size_mb,
       autoextensible,
       ROUND(maxbytes/1024/1024) AS max_mb
FROM dba_data_files
WHERE tablespace_name IN ('RAINRISK_DATA', 'RAINRISK_IDX');

-- 5. Check temporary tablespace size, autoextend, and maximum size
SELECT tablespace_name,
       ROUND(bytes/1024/1024) AS size_mb,
       autoextensible,
       ROUND(maxbytes/1024/1024) AS max_mb
FROM dba_temp_files
WHERE tablespace_name = 'RAINRISK_TEMP';

-- 6. Check archive logging mode
SELECT log_mode FROM v$database;