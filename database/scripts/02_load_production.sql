-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase IV: Load Production Data
-- =====================================================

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
SELECT
    TO_NUMBER(COUNTRY_UN_CODE),
    SPECIES_ALPHA_3_CODE,
    TO_NUMBER(AREA_CODE),
    ENVIRONMENT_ALPHA_2_CODE,
    MEASURE,
    PERIOD,
    TO_NUMBER(PRODUCTION_VALUE),
    STATUS_CODE
FROM STG_RWANDA_AQUACULTURE;

COMMIT;

-- Verify loaded records
SELECT COUNT(*) AS TOTAL_RECORDS
FROM AQUACULTURE_PRODUCTION;