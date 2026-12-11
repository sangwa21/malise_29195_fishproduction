-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: BULK_COLLECT_PRODUCTION

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: VALID YEAR 2024
PROMPT =====================================

BEGIN
    BULK_COLLECT_PRODUCTION(2024);
    DBMS_OUTPUT.PUT_LINE('PASSED: BULK COLLECT executed.');
END;
/

PROMPT =====================================
PROMPT TEST 2: INVALID YEAR
PROMPT =====================================

BEGIN
    BULK_COLLECT_PRODUCTION(2099);
    RAISE_APPLICATION_ERROR(-20982, 'Test failed.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20015 THEN
            DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
        ELSE
            RAISE;
        END IF;
END;
/

PROMPT =====================================
PROMPT TEST 3: NO RECORDS FOUND
PROMPT =====================================

SAVEPOINT BEFORE_EMPTY_TEST;

DELETE FROM AQUACULTURE_PRODUCTION
WHERE COUNTRY_CODE = 646
AND PRODUCTION_YEAR = 1979;

BEGIN
    BEGIN
        BULK_COLLECT_PRODUCTION(1979);
        DBMS_OUTPUT.PUT_LINE('FAILED: Expected no-record error.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20016 THEN
                DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;
END;
/

ROLLBACK TO BEFORE_EMPTY_TEST;

PROMPT =====================================
PROMPT VERIFY ORIGINAL DATA RESTORED
PROMPT =====================================

SELECT COUNT(*) AS RWANDA_RECORD_COUNT
FROM AQUACULTURE_PRODUCTION
WHERE COUNTRY_CODE = 646;

SELECT COUNT(*) AS RECORDS_FOR_1979
FROM AQUACULTURE_PRODUCTION
WHERE COUNTRY_CODE = 646
AND PRODUCTION_YEAR = 1979;

PROMPT =====================================
PROMPT BULK COLLECT TESTS COMPLETED
PROMPT =====================================