-- Name: Dylan
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

-- Archive logging is enabled at the CDB level, not separately for each PDB.
-- The database must be mounted, not open, to change its archive logging mode.
-- This setting affects all PDBs in the container database.
-- Archive logging helps preserve redo information for recovery.
-- Enable it only on your own local Oracle installation, not a shared server.

ALTER SYSTEM SET log_archive_dest_1=
  'LOCATION=C:\APP\ORADATA\ORCL\ARCHIVELOG' SCOPE=SPFILE;

SHUTDOWN IMMEDIATE;
STARTUP MOUNT;
ALTER DATABASE ARCHIVELOG;
ALTER DATABASE OPEN;

ARCHIVE LOG LIST;