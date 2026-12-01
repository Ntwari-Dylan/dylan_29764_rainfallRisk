-- Name: Dylan
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

-- Create data tablespace (100 MB, maximum 1 GB).
CREATE TABLESPACE rainrisk_data
DATAFILE 'C:\APP\ORADATA\ORCL\GROUPI_29764_DYLAN_RAINRISK_DB\RAINRISK_DATA01.DBF'
SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Create index tablespace (50 MB, maximum 500 MB).
CREATE TABLESPACE rainrisk_idx
DATAFILE 'C:\APP\ORADATA\ORCL\GROUPI_29764_DYLAN_RAINRISK_DB\RAINRISK_IDX01.DBF'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Create temporary tablespace (50 MB, maximum 500 MB).
CREATE TEMPORARY TABLESPACE rainrisk_temp
TEMPFILE 'C:\APP\ORADATA\ORCL\GROUPI_29764_DYLAN_RAINRISK_DB\RAINRISK_TEMP01.DBF'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Set administrator default and temporary tablespaces.
ALTER USER dylan_admin DEFAULT TABLESPACE rainrisk_data;
ALTER USER dylan_admin TEMPORARY TABLESPACE rainrisk_temp;

-- Grant unlimited quota on data and index tablespaces.
ALTER USER dylan_admin QUOTA UNLIMITED ON rainrisk_data;
ALTER USER dylan_admin QUOTA UNLIMITED ON rainrisk_idx;