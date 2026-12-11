-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System


-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase V: Stored Procedure 2
-- =====================================================

CREATE OR REPLACE PROCEDURE UPDATE_PRODUCTION_RECORD (
    P_COUNTRY_CODE      IN NUMBER,
    P_SPECIES_CODE      IN VARCHAR2,
    P_AREA_CODE         IN NUMBER,
    P_ENVIRONMENT_CODE  IN VARCHAR2,
    P_MEASURE_CODE      IN VARCHAR2,
    P_PRODUCTION_YEAR   IN NUMBER,
    P_NEW_VALUE         IN NUMBER,
    P_NEW_STATUS        IN VARCHAR2
)
AS
BEGIN
    SAVEPOINT UPDATE_RECORD_SP;

    IF P_COUNTRY_CODE <> 646 THEN
        RAISE_APPLICATION_ERROR(
            -20004, 'Only Rwanda records can be updated.'
        );
    END IF;

    IF P_NEW_VALUE IS NULL OR P_NEW_VALUE < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20005, 'Production value must be zero or greater.'
        );
    END IF;

    UPDATE AQUACULTURE_PRODUCTION
    SET PRODUCTION_VALUE = P_NEW_VALUE,
        STATUS_CODE = P_NEW_STATUS
    WHERE COUNTRY_CODE = P_COUNTRY_CODE
      AND SPECIES_CODE = P_SPECIES_CODE
      AND AREA_CODE = P_AREA_CODE
      AND ENVIRONMENT_CODE = P_ENVIRONMENT_CODE
      AND MEASURE_CODE = P_MEASURE_CODE
      AND PRODUCTION_YEAR = P_PRODUCTION_YEAR;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20006, 'Production record not found.'
        );
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO UPDATE_RECORD_SP;
        RAISE;
END;
/
