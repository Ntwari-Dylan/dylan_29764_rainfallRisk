-- Name: Dylan
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

-- Create the project PDB and its administrator.
CREATE PLUGGABLE DATABASE groupi_29764_dylan_rainrisk_db
ADMIN USER dylan_admin IDENTIFIED BY Dylan
ROLES=(DBA)
FILE_NAME_CONVERT=(
'C:\APP\ORADATA\ORCL\PDBSEED\',
'C:\APP\ORADATA\ORCL\GROUPI_29764_DYLAN_RAINRISK_DB\'
);

-- Open the PDB and save its open state.
ALTER PLUGGABLE DATABASE groupi_29764_dylan_rainrisk_db OPEN;
ALTER PLUGGABLE DATABASE groupi_29764_dylan_rainrisk_db SAVE STATE;
