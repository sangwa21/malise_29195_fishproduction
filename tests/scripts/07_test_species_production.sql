-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System
-- Test: GET_SPECIES_PRODUCTION

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: FCP PRODUCTION FOR 2024
PROMPT =====================================

DECLARE
    V_RESULT NUMBER;
BEGIN
    V_RESULT := GET_SPECIES_PRODUCTION('FCP', 2024);

    DBMS_OUTPUT.PUT_LINE('FCP production: ' || V_RESULT);

    IF V_RESULT = 10 THEN
        DBMS_OUTPUT.PUT_LINE('PASSED: Expected production returned.');
    ELSE
        RAISE_APPLICATION_ERROR(-20987, 'Unexpected species production.');
    END IF;
END;
/

PROMPT =====================================
PROMPT TEST 2: NULL SPECIES CODE
PROMPT =====================================

BEGIN
    DECLARE
        V_RESULT NUMBER;
    BEGIN
        V_RESULT := GET_SPECIES_PRODUCTION(NULL, 2024);
    END;

    RAISE_APPLICATION_ERROR(-20986, 'Test failed: NULL species accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20013 THEN
            DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
        ELSE
            RAISE;
        END IF;
END;
/

PROMPT =====================================
PROMPT TEST 3: INVALID YEAR
PROMPT =====================================

BEGIN
    DECLARE
        V_RESULT NUMBER;
    BEGIN
        V_RESULT := GET_SPECIES_PRODUCTION('FCP', 2099);
    END;

    RAISE_APPLICATION_ERROR(-20985, 'Test failed: invalid year accepted.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20014 THEN
            DBMS_OUTPUT.PUT_LINE('PASSED: ' || SQLERRM);
        ELSE
            RAISE;
        END IF;
END;
/