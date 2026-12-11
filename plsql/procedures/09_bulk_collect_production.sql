-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System

CREATE OR REPLACE PROCEDURE BULK_COLLECT_PRODUCTION (
    P_YEAR IN NUMBER
)
AS
    TYPE PRODUCTION_LIST IS TABLE OF AQUACULTURE_PRODUCTION%ROWTYPE;

    V_PRODUCTION PRODUCTION_LIST;

    CURSOR C_PRODUCTION IS
        SELECT *
        FROM AQUACULTURE_PRODUCTION
        WHERE COUNTRY_CODE = 646
          AND PRODUCTION_YEAR = P_YEAR;

BEGIN
    IF P_YEAR IS NULL OR P_YEAR < 1978 OR P_YEAR > 2024 THEN
        RAISE_APPLICATION_ERROR(
            -20015, 'Enter a valid production year from 1978 to 2024.'
        );
    END IF;

    OPEN C_PRODUCTION;
    FETCH C_PRODUCTION BULK COLLECT INTO V_PRODUCTION;
    CLOSE C_PRODUCTION;

    IF V_PRODUCTION.COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20016, 'No production records found for this year.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE('Production records for ' || P_YEAR);
    DBMS_OUTPUT.PUT_LINE('Total records: ' || V_PRODUCTION.COUNT);

    FOR I IN 1..V_PRODUCTION.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Species: ' || V_PRODUCTION(I).SPECIES_CODE ||
            ' | Quantity: ' || V_PRODUCTION(I).PRODUCTION_VALUE
        );
    END LOOP;

EXCEPTION
    WHEN OTHERS THEN
        IF C_PRODUCTION%ISOPEN THEN
            CLOSE C_PRODUCTION;
        END IF;
        RAISE;
END;
/