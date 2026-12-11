-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: GET_PRODUCTION_SUMMARY

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: VALID YEAR 2024
PROMPT =====================================

DECLARE
    V_TOTAL_RECORDS NUMBER;
    V_TOTAL_QUANTITY NUMBER;
    V_AVERAGE_QUANTITY NUMBER;
BEGIN
    GET_PRODUCTION_SUMMARY(
        2024,
        V_TOTAL_RECORDS,
        V_TOTAL_QUANTITY,
        V_AVERAGE_QUANTITY
    );

    DBMS_OUTPUT.PUT_LINE('Records: ' || V_TOTAL_RECORDS);
    DBMS_OUTPUT.PUT_LINE('Total quantity: ' || V_TOTAL_QUANTITY);
    DBMS_OUTPUT.PUT_LINE('Average quantity: ' || V_AVERAGE_QUANTITY);
    DBMS_OUTPUT.PUT_LINE('PASSED: Summary retrieved.');
END;
/

PROMPT =====================================
PROMPT TEST 2: INVALID YEAR
PROMPT =====================================

BEGIN
    DECLARE
        V_RECORDS NUMBER;
        V_TOTAL NUMBER;
        V_AVERAGE NUMBER;
    BEGIN
        GET_PRODUCTION_SUMMARY(
            2099, V_RECORDS, V_TOTAL, V_AVERAGE
        );
    END;

    RAISE_APPLICATION_ERROR(-20994, 'Test failed: invalid year accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20007 THEN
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