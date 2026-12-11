-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System

CREATE OR REPLACE FUNCTION GET_SPECIES_PRODUCTION (
    P_SPECIES_CODE IN VARCHAR2,
    P_YEAR IN NUMBER
)
RETURN NUMBER
AS
    V_TOTAL NUMBER;
BEGIN
    IF P_SPECIES_CODE IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20013, 'Species code cannot be empty.'
        );
    END IF;

    IF P_YEAR IS NULL OR P_YEAR < 1978 OR P_YEAR > 2024 THEN
        RAISE_APPLICATION_ERROR(
            -20014, 'Enter a valid production year from 1978 to 2024.'
        );
    END IF;

    SELECT NVL(SUM(PRODUCTION_VALUE), 0)
    INTO V_TOTAL
    FROM AQUACULTURE_PRODUCTION
    WHERE SPECIES_CODE = UPPER(P_SPECIES_CODE)
      AND PRODUCTION_YEAR = P_YEAR;

    RETURN V_TOTAL;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/