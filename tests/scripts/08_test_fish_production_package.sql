-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: FISH_PRODUCTION_PKG

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: PACKAGE TOTAL_PRODUCTION
PROMPT =====================================

DECLARE
    V_RESULT NUMBER;
BEGIN
    V_RESULT := FISH_PRODUCTION_PKG.TOTAL_PRODUCTION(2024);

    DBMS_OUTPUT.PUT_LINE('Total: ' || V_RESULT);

    IF V_RESULT = 8392 THEN
        DBMS_OUTPUT.PUT_LINE('PASSED');
    ELSE
        RAISE_APPLICATION_ERROR(-20984, 'Unexpected total.');
    END IF;
END;
/

PROMPT =====================================
PROMPT TEST 2: PACKAGE AVERAGE_PRODUCTION
PROMPT =====================================

DECLARE
    V_RESULT NUMBER;
BEGIN
    V_RESULT := FISH_PRODUCTION_PKG.AVERAGE_PRODUCTION(2024);

    DBMS_OUTPUT.PUT_LINE('Average: ' || V_RESULT);

    IF ABS(V_RESULT - 1678.4) < 0.0001 THEN
        DBMS_OUTPUT.PUT_LINE('PASSED');
    ELSE
        RAISE_APPLICATION_ERROR(-20983, 'Unexpected average.');
    END IF;
END;
/

PROMPT =====================================
PROMPT TEST 3: PACKAGE ADD_RECORD
PROMPT =====================================

SAVEPOINT BEFORE_PACKAGE_ADD;

BEGIN
    FISH_PRODUCTION_PKG.ADD_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2025, 12.5, 'A'
    );

    DBMS_OUTPUT.PUT_LINE('PASSED: Package added the temporary record.');
END;
/

ROLLBACK TO BEFORE_PACKAGE_ADD;

PROMPT =====================================
PROMPT TEST 4: PACKAGE UPDATE_RECORD
PROMPT =====================================

SAVEPOINT BEFORE_PACKAGE_UPDATE;

BEGIN
    FISH_PRODUCTION_PKG.UPDATE_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2024, 99.99, 'A'
    );

    DBMS_OUTPUT.PUT_LINE('PASSED: Package updated the record.');
END;
/

ROLLBACK TO BEFORE_PACKAGE_UPDATE;

PROMPT =====================================
PROMPT FINAL VERIFICATION
PROMPT =====================================

SELECT PRODUCTION_VALUE, STATUS_CODE
FROM AQUACULTURE_PRODUCTION
WHERE COUNTRY_CODE = 646
  AND SPECIES_CODE = 'FCP'
  AND AREA_CODE = 1
  AND ENVIRONMENT_CODE = 'IN'
  AND MEASURE_CODE = 'Q_tlw'
  AND PRODUCTION_YEAR = 2024;

SELECT COUNT(*) AS RWANDA_RECORD_COUNT
FROM AQUACULTURE_PRODUCTION
WHERE COUNTRY_CODE = 646;