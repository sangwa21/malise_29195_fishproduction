-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: GET_AVERAGE_PRODUCTION

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: AVERAGE PRODUCTION FOR 2024
PROMPT =====================================

DECLARE
    V_RESULT NUMBER;
BEGIN
    V_RESULT := GET_AVERAGE_PRODUCTION(2024);

    DBMS_OUTPUT.PUT_LINE('Average production: ' || V_RESULT);

    IF ABS(V_RESULT - 1678.4) < 0.0001 THEN
        DBMS_OUTPUT.PUT_LINE('PASSED: Expected average returned.');
    ELSE
        RAISE_APPLICATION_ERROR(-20989, 'Unexpected average production.');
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
        V_RESULT := GET_AVERAGE_PRODUCTION(2099);
    END;

    RAISE_APPLICATION_ERROR(-20988, 'Test failed: invalid year accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20012 THEN
            DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
        ELSE
            RAISE;
        END IF;
END;
/