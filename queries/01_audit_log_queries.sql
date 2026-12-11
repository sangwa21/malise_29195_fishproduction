-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System

-- 1. View all audit records
SELECT AUDIT_ID,
       DB_USERNAME,
       ACTION_DATE,
       TABLE_NAME,
       OPERATION,
       RESULT,
       DETAILS
FROM FISH_PRODUCTION_AUDIT
ORDER BY AUDIT_ID;

-- 2. Count allowed and denied operations
SELECT RESULT,
       COUNT(*) AS TOTAL_ATTEMPTS
FROM FISH_PRODUCTION_AUDIT
GROUP BY RESULT;

-- 3. View operations by database user
SELECT DB_USERNAME,
       OPERATION,
       RESULT,
       COUNT(*) AS TOTAL_ATTEMPTS
FROM FISH_PRODUCTION_AUDIT
GROUP BY DB_USERNAME, OPERATION, RESULT
ORDER BY DB_USERNAME, OPERATION;