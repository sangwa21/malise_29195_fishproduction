-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System

CREATE OR REPLACE FUNCTION GET_AVERAGE_PRODUCTION (
    P_YEAR IN NUMBER
)
RETURN NUMBER
AS
    V_AVERAGE NUMBER;
BEGIN
    IF P_YEAR IS NULL OR P_YEAR < 1978 OR P_YEAR > 2024 THEN
        RAISE_APPLICATION_ERROR(
            -20012, 'Enter a valid production year from 1978 to 2024.'
        );
    END IF;

    SELECT NVL(AVG(PRODUCTION_VALUE), 0)
    INTO V_AVERAGE
    FROM AQUACULTURE_PRODUCTION
    WHERE PRODUCTION_YEAR = P_YEAR;

    RETURN V_AVERAGE;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/