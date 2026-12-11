-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase III: Administrator Configuration
-- =====================================================

-- Run as SYSDBA from CDB$ROOT.

ALTER SESSION SET CONTAINER = GROUPB_29195_MALISE_FISH_DB;

-- Grant administrator privileges.
GRANT DBA TO SANGWA_ADMIN;

-- Verify administrator account.
SELECT username, account_status
FROM dba_users
WHERE username = 'SANGWA_ADMIN';