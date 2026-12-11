-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase III: ARCHIVELOG Configuration
-- =====================================================

-- Run as SYSDBA from CDB$ROOT.
-- This restarts the entire CDB.
-- Only run during an approved maintenance window.

SHUTDOWN IMMEDIATE;
STARTUP MOUNT;

ALTER DATABASE ARCHIVELOG;

ALTER DATABASE OPEN;

ARCHIVE LOG LIST;