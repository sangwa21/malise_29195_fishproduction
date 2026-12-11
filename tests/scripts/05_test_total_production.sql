-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: GET_TOTAL_PRODUCTION

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: TOTAL PRODUCTION FOR 2024
PROMPT =====================================

DECLARE
    V_RESULT NUMBER;
BEGIN
    V_RESULT := GET_TOTAL_PRODUCTION(2024);

    DBMS_OUTPUT.PUT_LINE('Total production: ' || V_RESULT);

    IF V_RESULT = 8392 THEN
        DBMS_OUTPUT.PUT_LINE('PASSED: Expected total returned.');
    ELSE
        RAISE_APPLICATION_ERROR(-20991, 'Unexpected total production.');
    END IF;
END;
/

PROMPT =====================================
PROMPT TEST 2: INVALID YEAR
PROMPT =====================================

BEGIN
    DECLARE
        V_RESULT NUMBER;
    BEGIN
        V_RESULT := GET_TOTAL_PRODUCTION(2099);
    END;

    RAISE_APPLICATION_ERROR(-20990, 'Test failed: invalid year accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20011 THEN
            DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
        ELSE
            RAISE;
        END IF;
END;
/