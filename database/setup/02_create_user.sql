-- Name: Dylan
-- Student ID: 29764
-- Group: I
-- Project: Rwanda Rainfall Monitoring and Flood Risk Assessment System

-- The PDB administrator was created during PDB creation.
-- Username: dylan_admin
-- Password: Dylan

-- The DBA role was assigned using ROLES=(DBA)
-- in the CREATE PLUGGABLE DATABASE statement.

-- Verify the administrator.
SELECT username
FROM dba_users
WHERE username = 'DYLAN_ADMIN';

-- Verify the DBA role.
SELECT granted_role
FROM dba_role_privs
WHERE grantee = 'DYLAN_ADMIN';