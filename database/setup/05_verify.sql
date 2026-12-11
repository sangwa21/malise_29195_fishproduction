-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase III: Final Verification
-- =====================================================

-- Run as SYSDBA from CDB$ROOT.

SHOW USER;
SHOW CON_NAME;

-- Verify project PDB.
SELECT name, open_mode
FROM v$pdbs
WHERE name = 'GROUPB_29195_MALISE_FISH_DB';

-- Verify saved PDB state.
SELECT con_name, state
FROM dba_pdb_saved_states
WHERE con_name = 'GROUPB_29195_MALISE_FISH_DB';

-- Verify administrator and roles.
SELECT username, account_status, default_tablespace,
       temporary_tablespace
FROM dba_users
WHERE username = 'SANGWA_ADMIN';

SELECT granted_role
FROM dba_role_privs
WHERE grantee = 'SANGWA_ADMIN';

-- Verify tablespaces.
SELECT tablespace_name, contents
FROM dba_tablespaces
WHERE tablespace_name IN
('FISH_DATA', 'FISH_IDX', 'FISH_TEMP');

-- Verify tablespace sizes and autoextension.
SELECT tablespace_name, file_name, bytes/1024/1024 AS size_mb,
       autoextensible, maxbytes/1024/1024 AS max_size_mb
FROM dba_data_files
WHERE tablespace_name IN ('FISH_DATA', 'FISH_IDX')
UNION ALL
SELECT tablespace_name, file_name, bytes/1024/1024,
       autoextensible, maxbytes/1024/1024
FROM dba_temp_files
WHERE tablespace_name = 'FISH_TEMP';

-- Verify unlimited quotas.
SELECT tablespace_name, username, max_bytes
FROM dba_ts_quotas
WHERE username = 'SANGWA_ADMIN';

-- Verify ARCHIVELOG.
SELECT log_mode FROM v$database;

-- Verify HTTPS port.
SELECT DBMS_XDB_CONFIG.GETHTTPSPORT() AS HTTPS_PORT
FROM dual;