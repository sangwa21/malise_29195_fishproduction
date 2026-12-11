-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System


-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase V: Stored Procedure 1
-- =====================================================

CREATE OR REPLACE PROCEDURE ADD_PRODUCTION_RECORD (
    P_COUNTRY_CODE      IN NUMBER,
    P_SPECIES_CODE      IN VARCHAR2,
    P_AREA_CODE         IN NUMBER,
    P_ENVIRONMENT_CODE  IN VARCHAR2,
    P_MEASURE_CODE      IN VARCHAR2,
    P_PRODUCTION_YEAR   IN NUMBER,
    P_PRODUCTION_VALUE  IN NUMBER,
    P_STATUS_CODE       IN VARCHAR2
)
AS
BEGIN
    SAVEPOINT ADD_RECORD_SP;

    IF P_COUNTRY_CODE <> 646 THEN
        RAISE_APPLICATION_ERROR(
            -20001, 'Only Rwanda records are allowed.'
        );
    END IF;

    IF P_PRODUCTION_VALUE IS NULL
       OR P_PRODUCTION_VALUE < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002, 'Production value must be zero or greater.'
        );
    END IF;

    INSERT INTO AQUACULTURE_PRODUCTION (
        COUNTRY_CODE,
        SPECIES_CODE,
        AREA_CODE,
        ENVIRONMENT_CODE,
        MEASURE_CODE,
        PRODUCTION_YEAR,
        PRODUCTION_VALUE,
        STATUS_CODE
    )
    VALUES (
        P_COUNTRY_CODE,
        P_SPECIES_CODE,
        P_AREA_CODE,
        P_ENVIRONMENT_CODE,
        P_MEASURE_CODE,
        P_PRODUCTION_YEAR,
        P_PRODUCTION_VALUE,
        P_STATUS_CODE
    );

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK TO ADD_RECORD_SP;
        RAISE_APPLICATION_ERROR(
            -20003, 'This production record already exists.'
        );

    WHEN OTHERS THEN
        ROLLBACK TO ADD_RECORD_SP;
        RAISE;
END;
/
