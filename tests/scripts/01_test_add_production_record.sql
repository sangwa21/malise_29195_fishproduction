-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: ADD_PRODUCTION_RECORD

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: VALID RWANDA PRODUCTION RECORD
PROMPT =====================================

SAVEPOINT BEFORE_ADD_TEST;

DECLARE
    V_COUNT NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM AQUACULTURE_PRODUCTION
    WHERE COUNTRY_CODE = 646
      AND SPECIES_CODE = 'FCP'
      AND AREA_CODE = 1
      AND ENVIRONMENT_CODE = 'IN'
      AND MEASURE_CODE = 'Q_tlw'
      AND PRODUCTION_YEAR = 2025;

    IF V_COUNT > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20999,
            'Test record already exists. Choose another year.'
        );
    END IF;

    ADD_PRODUCTION_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2025, 12.5, 'A'
    );

    DBMS_OUTPUT.PUT_LINE('PASSED: Record inserted.');
END;
/

ROLLBACK TO BEFORE_ADD_TEST;

PROMPT =====================================
PROMPT TEST 2: INVALID COUNTRY
PROMPT =====================================

BEGIN
    ADD_PRODUCTION_RECORD(
        840, 'FCP', 1, 'IN', 'Q_tlw', 2025, 12.5, 'A'
    );

    RAISE_APPLICATION_ERROR(-20998, 'Test failed: invalid country accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20001 THEN
            DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
        ELSE
            RAISE;
        END IF;
END;
/

PROMPT =====================================
PROMPT TEST 3: NEGATIVE PRODUCTION VALUE
PROMPT =====================================

BEGIN
    ADD_PRODUCTION_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2025, -5, 'A'
    );

    RAISE_APPLICATION_ERROR(-20997, 'Test failed: negative value accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20002 THEN
            DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
        ELSE
            RAISE;
        END IF;
END;
/

PROMPT =====================================
PROMPT FINAL RECORD COUNT
PROMPT =====================================

SELECT COUNT(*) AS RWANDA_RECORD_COUNT
FROM AQUACULTURE_PRODUCTION
WHERE COUNTRY_CODE = 646;