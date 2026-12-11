-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: DELETE_PRODUCTION_RECORD

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: DELETE TEMPORARY RECORD
PROMPT =====================================

SAVEPOINT BEFORE_DELETE_TEST;

BEGIN
    ADD_PRODUCTION_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2025, 12.5, 'A'
    );

    DBMS_OUTPUT.PUT_LINE('Temporary record created.');

    DELETE_PRODUCTION_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2025
    );

    DBMS_OUTPUT.PUT_LINE('PASSED: Temporary record deleted.');
END;
/

ROLLBACK TO BEFORE_DELETE_TEST;

PROMPT =====================================
PROMPT TEST 2: INVALID COUNTRY
PROMPT =====================================

BEGIN
    DELETE_PRODUCTION_RECORD(
        840, 'FCP', 1, 'IN', 'Q_tlw', 2025
    );

    RAISE_APPLICATION_ERROR(-20993, 'Test failed: invalid country accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20009 THEN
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
    DELETE_PRODUCTION_RECORD(
        646, 'FCP', 1, 'IN', 'Q_tlw', 2099
    );

    RAISE_APPLICATION_ERROR(-20992, 'Test failed: missing record accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20010 THEN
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