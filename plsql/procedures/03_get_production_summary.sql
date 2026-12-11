-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System


-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase V: Stored Procedure 3
-- =====================================================

CREATE OR REPLACE PROCEDURE GET_PRODUCTION_SUMMARY (
    P_YEAR IN NUMBER,
    P_TOTAL_RECORDS OUT NUMBER,
    P_TOTAL_QUANTITY OUT NUMBER,
    P_AVERAGE_QUANTITY OUT NUMBER
)
AS
BEGIN
    IF P_YEAR IS NULL OR P_YEAR < 1978 OR P_YEAR > 2024 THEN
        RAISE_APPLICATION_ERROR(
            -20007, 'Enter a valid production year from 1978 to 2024.'
        );
    END IF;

    SELECT COUNT(*),
           NVL(SUM(PRODUCTION_VALUE), 0),
           NVL(AVG(PRODUCTION_VALUE), 0)
    INTO P_TOTAL_RECORDS,
         P_TOTAL_QUANTITY,
         P_AVERAGE_QUANTITY
    FROM AQUACULTURE_PRODUCTION
    WHERE PRODUCTION_YEAR = P_YEAR;

    IF P_TOTAL_RECORDS = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20008, 'No production records found for this year.'
        );
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/
