-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: PL/SQL Compilation Verification

PROMPT =====================================
PROMPT CURRENT DATABASE
PROMPT =====================================

SHOW CON_NAME;

PROMPT =====================================
PROMPT PL/SQL OBJECT COMPILATION STATUS
PROMPT =====================================

SELECT
    OBJECT_NAME,
    OBJECT_TYPE,
    STATUS
FROM USER_OBJECTS
WHERE OBJECT_TYPE IN (
    'PROCEDURE',
    'FUNCTION',
    'PACKAGE',
    'PACKAGE BODY'
)
ORDER BY OBJECT_TYPE, OBJECT_NAME;

PROMPT =====================================
PROMPT COMPILATION ERRORS
PROMPT =====================================

SELECT
    NAME,
    TYPE,
    LINE,
    POSITION,
    TEXT
FROM USER_ERRORS
ORDER BY NAME, SEQUENCE;

PROMPT =====================================
PROMPT COMPILATION VERIFICATION COMPLETED
PROMPT =====================================