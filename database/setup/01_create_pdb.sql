-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase III: PDB Creation
-- =====================================================

-- Run as SYSDBA from CDB$ROOT.

ACCEPT admin_password CHAR PROMPT 'Enter SANGWA_ADMIN password: ' HIDE

CREATE PLUGGABLE DATABASE GROUPB_29195_MALISE_FISH_DB
ADMIN USER SANGWA_ADMIN
IDENTIFIED BY "&admin_password"
ROLES = (DBA)
FILE_NAME_CONVERT = (
'C:\APP\USER\PRODUCT\21C\ORADATA\XE\PDBSEED\',
'C:\APP\USER\PRODUCT\21C\ORADATA\XE\GROUPB_29195_MALISE_FISH_DB\'
);

UNDEFINE admin_password

-- Open and save the PDB state.
ALTER PLUGGABLE DATABASE GROUPB_29195_MALISE_FISH_DB OPEN;
ALTER PLUGGABLE DATABASE GROUPB_29195_MALISE_FISH_DB SAVE STATE;