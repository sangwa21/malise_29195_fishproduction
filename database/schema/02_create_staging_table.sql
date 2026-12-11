-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase IV: Staging Table
-- =====================================================

CREATE TABLE STG_RWANDA_AQUACULTURE (
    COUNTRY_UN_CODE VARCHAR2(3),
    SPECIES_ALPHA_3_CODE VARCHAR2(3),
    AREA_CODE VARCHAR2(10),
    ENVIRONMENT_ALPHA_2_CODE VARCHAR2(2),
    MEASURE VARCHAR2(50),
    PERIOD NUMBER(4),
    PRODUCTION_VALUE NUMBER(20,6),
    STATUS_CODE VARCHAR2(10)
);