-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: UPDATE_PRODUCTION_RECORD

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: VALID UPDATE
PROMPT =====================================

SAVEPOINT BEFORE_UPDATE_TEST;

BEGIN
    UPDATE_PRODUCTION_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2024, 99.99, 'A'
    );

    DBMS_OUTPUT.PUT_LINE('PASSED: Record updated successfully.');
END;
/

ROLLBACK TO BEFORE_UPDATE_TEST;

PROMPT Original value should remain 10:

SELECT PRODUCTION_VALUE, STATUS_CODE
FROM AQUACULTURE_PRODUCTION
WHERE COUNTRY_CODE = 646
  AND SPECIES_CODE = 'FCP'
  AND AREA_CODE = 1
  AND ENVIRONMENT_CODE = 'IN'
  AND MEASURE_CODE = 'Q_tlw'
  AND PRODUCTION_YEAR = 2024;

PROMPT =====================================
PROMPT TEST 2: NEGATIVE VALUE
PROMPT =====================================

BEGIN
    UPDATE_PRODUCTION_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2024, -10, 'A'
    );

    RAISE_APPLICATION_ERROR(-20996, 'Test failed: negative value accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20005 THEN
            DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
        ELSE
            RAISE;
        END IF;
END;
/

PROMPT =====================================
PROMPT TEST 3: NON-EXISTING RECORD
PROMPT =====================================

BEGIN
    UPDATE_PRODUCTION_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2099, 50, 'A'
    );

    RAISE_APPLICATION_ERROR(-20995, 'Test failed: missing record accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20006 THEN
            DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
        ELSE
            RAISE;
        END IF;
END;
/

PROMPT =====================================
PROMPT FINAL VERIFICATION
PROMPT =====================================

SELECT COUNT(*) AS RWANDA_RECORD_COUNT
FROM AQUACULTURE_PRODUCTION
WHERE COUNTRY_CODE = 646;